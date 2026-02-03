<?php

namespace App\Http\Controllers;

use App\Models\Transaction;
use App\Models\Toy;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Shipping;
use App\Models\ActivityLog;
use App\Models\User;
use App\Notifications\ReturnProcessedNotification;
use App\Notifications\OrderStatusNotification;
use App\Notifications\StockOutNotification;
use App\Notifications\NewOrderNotification;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Carbon\Carbon;

class TransactionController extends Controller
{
    // User: Rent a toy
    public function rent(Request $request, Toy $toy)
    {
        // Check stock
        if ($toy->stok <= 0) {
            return back()->with('error', 'Maaf, stok mainan ini sedang habis.');
        }

        $today = Carbon::today();
        $defaultToyDurationDays = 3; // Default duration for single rent

        // Create Order
        $order = Order::create([
            'user_id' => Auth::id(),
            'start_date' => $today,
            'end_date' => $today->copy()->addDays($defaultToyDurationDays),
            'total_price' => $toy->harga_sewa,
            'status' => 'Pending',
        ]);

        // Create Order Item
        OrderItem::create([
            'order_id' => $order->id,
            'toy_id' => $toy->id,
            'quantity' => 1,
            'price' => $toy->harga_sewa,
        ]);

        // Create transaction linked to Order
        Transaction::create([
            'user_id' => Auth::id(),
            'toy_id' => $toy->id,
            'order_id' => $order->id,
            'tanggal_sewa' => $today,
            'due_date' => $today->copy()->addDays($defaultToyDurationDays),
            'status' => 'menunggu_pembayaran',
        ]);

        // Create Shipping
        Shipping::create([
            'order_id' => $order->id,
            'user_id' => Auth::id(),
            'address' => Auth::user()->address ?? 'Belum diatur',
            'status' => 'Pending',
            'schedule_at' => Carbon::tomorrow(),
        ]);

        // Decrement stock
        $toy->decrement('stok');
        
        ActivityLog::create([
            'user_id' => Auth::id(),
            'action' => 'sewa',
            'description' => 'Sewa mainan (Direct)',
            'properties' => ['toy_id' => $toy->id, 'toy_nama' => $toy->nama, 'order_id' => $order->id],
        ]);

        if ($toy->stok <= 0) {
            $this->notifyAdminsStockOut($toy);
        }

        // Notify Admins
        $admins = User::whereIn('role', ['admin', 'super_admin'])->get();
        foreach ($admins as $admin) {
            $admin->notify(new NewOrderNotification($order));
        }

        return redirect()->route('user.orders')->with('success', 'Berhasil menyewa mainan! Silakan lakukan pembayaran.');
    }

    // User: History
    public function history()
    {
        $transactions = Transaction::with(['toy', 'order'])
            ->where('user_id', Auth::id())
            ->orderBy('created_at', 'desc')
            ->get();

        return view('transactions.history', compact('transactions'));
    }

    // Admin: List all transactions
    public function index()
    {
        $transactions = Transaction::with(['user', 'toy'])
            ->orderBy('created_at', 'desc')
            ->get();

        return view('transactions.index', compact('transactions'));
    }

    // Admin: Return form
    public function returnForm(Transaction $transaction)
    {
        if ($transaction->status === 'kembali') {
            return back()->with('error', 'Transaksi sudah dikembalikan.');
        }
        return view('transactions.return', compact('transaction'));
    }

    // Admin: Process return with penalty and condition
    public function processReturn(Request $request, Transaction $transaction)
    {
        if ($transaction->status === 'kembali') {
            return back()->with('error', 'Transaksi sudah dikembalikan.');
        }

        $request->validate([
            'return_date' => 'required|date',
            'condition' => 'required|in:normal,rusak',
        ]);

        $returnDate = Carbon::parse($request->input('return_date'));
        $dueDate = $transaction->due_date ? Carbon::parse($transaction->due_date) : null;
        $lateDays = ($dueDate && $returnDate->gt($dueDate)) ? $returnDate->diffInDays($dueDate) : 0;
        $penalty = $lateDays > 0 ? ($transaction->toy->harga_sewa * 0.10 * $lateDays) : 0;

        $transaction->update([
            'tanggal_kembali' => $returnDate,
            'condition' => $request->input('condition'),
            'penalty_amount' => $penalty,
            'status' => 'kembali',
        ]);

        ActivityLog::create([
            'user_id' => Auth::id(), // Admin who processed it
            'action' => 'return_processed',
            'description' => 'Memproses pengembalian mainan',
            'properties' => [
                'transaction_id' => $transaction->id,
                'user_id' => $transaction->user_id, // The user who rented
                'toy_id' => $transaction->toy_id
            ],
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
        ]);

        // Return stock
        $transaction->toy->increment('stok');

        // Update related order status if applicable
        if ($transaction->order) {
            $this->updateOrderStatus($transaction->order);
        }
        // Notify user about return processed
        $transaction->user?->notify(new ReturnProcessedNotification(
            $transaction->id,
            $transaction->toy->id,
            $transaction->toy->nama,
            $penalty
        ));

        return redirect()->route('admin.transactions')->with('success', 'Pengembalian diproses.');
    }

    protected function updateOrderStatus(\App\Models\Order $order): void
    {
        $totalTransactions = Transaction::where('order_id', $order->id)->count();
        $returned = Transaction::where('order_id', $order->id)->where('status', 'kembali')->count();
        if ($totalTransactions > 0 && $returned === $totalTransactions) {
            $order->update(['status' => 'Selesai']);
            $order->user?->notify(new OrderStatusNotification($order->id, 'Selesai'));
        }
    }

    protected function notifyAdminsStockOut(Toy $toy): void
    {
        $admins = \App\Models\User::whereIn('role', ['admin', 'super_admin'])->get();
        foreach ($admins as $admin) {
            $admin->notify(new StockOutNotification($toy->id, $toy->nama));
        }
    }
}
