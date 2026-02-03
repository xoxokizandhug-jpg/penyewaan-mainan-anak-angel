<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Order;
use App\Models\User;
use App\Models\ActivityLog;

class OrderController extends Controller
{
    protected array $allowedStatuses = [
        'Pending',
        'Dibayar',
        'Diproses',
        'Dikirim',
        'Aktif Disewa',
        'Selesai',
        'Dibatalkan',
    ];

    public function adminIndex()
    {
        $orders = Order::with('user')->orderByDesc('id')->get();
        $statuses = $this->allowedStatuses;
        return view('orders.admin.index', compact('orders', 'statuses'));
    }

    public function userIndex()
    {
        $orders = Order::with('items')->where('user_id', Auth::id())->orderByDesc('id')->get();
        return view('orders.user.index', compact('orders'));
    }

    public function updateStatus(Request $request, Order $order)
    {
        $request->validate([
            'status' => 'required|string|in:' . implode(',', $this->allowedStatuses),
        ]);
        $order->update([
            'status' => $request->status,
        ]);

        ActivityLog::create([
            'user_id' => Auth::id(),
            'action' => 'update_order_status',
            'description' => 'Mengubah status order menjadi ' . $request->status,
            'properties' => ['order_id' => $order->id, 'new_status' => $request->status],
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
        ]);

        return back()->with('success', 'Status order diperbarui.');
    }
}
