<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Carbon\Carbon;
use App\Models\Payment;
use App\Models\Transaction;
use Barryvdh\DomPDF\Facade\Pdf;

class ReportController extends Controller
{
    public function finance(Request $request)
    {
        $start = Carbon::parse($request->input('start', Carbon::now()->startOfMonth()->toDateString()))->startOfDay();
        $end = Carbon::parse($request->input('end', Carbon::now()->toDateString()))->endOfDay();
        $payments = Payment::with(['order', 'user'])
            ->where('status', 'Verified')
            ->whereBetween('created_at', [$start, $end])
            ->orderByDesc('id')
            ->get();
        $total = $payments->sum('amount');
        return view('reports.admin.finance', compact('payments', 'total', 'start', 'end'));
    }

    public function rentals(Request $request)
    {
        $start = Carbon::parse($request->input('start', Carbon::now()->startOfMonth()->toDateString()))->startOfDay();
        $end = Carbon::parse($request->input('end', Carbon::now()->toDateString()))->endOfDay();
        $transactions = Transaction::with(['user', 'toy', 'order'])
            ->whereBetween('tanggal_sewa', [$start, $end])
            ->orderByDesc('id')
            ->get();
        $rentCount = $transactions->count();
        $returnCount = Transaction::where('status', 'kembali')
            ->whereBetween('tanggal_kembali', [$start, $end])
            ->count();
        $penaltyTotal = Transaction::whereBetween('tanggal_kembali', [$start, $end])->sum('penalty_amount');
        return view('reports.admin.rentals', compact('transactions', 'rentCount', 'returnCount', 'penaltyTotal', 'start', 'end'));
    }

    public function exportFinance(Request $request)
    {
        $start = Carbon::parse($request->input('start', Carbon::now()->startOfMonth()->toDateString()))->startOfDay();
        $end = Carbon::parse($request->input('end', Carbon::now()->toDateString()))->endOfDay();
        $payments = Payment::with(['order', 'user'])
            ->where('status', 'Verified')
            ->whereBetween('created_at', [$start, $end])
            ->orderByDesc('id')
            ->get();

        $filename = "laporan-keuangan-" . date('Y-m-d-His') . ".csv";
        $handle = fopen('php://output', 'w');
        
        return response()->stream(function () use ($handle, $payments) {
            fputcsv($handle, ['Waktu', 'Order ID', 'User', 'Metode', 'Jumlah', 'Status']);
            foreach ($payments as $p) {
                fputcsv($handle, [
                    $p->created_at,
                    $p->order_id,
                    $p->user->name ?? $p->user->email ?? '-',
                    $p->method,
                    $p->amount,
                    $p->status
                ]);
            }
            fclose($handle);
        }, 200, [
            'Content-Type' => 'text/csv',
            'Content-Disposition' => "attachment; filename=\"$filename\"",
        ]);
    }

    public function exportPdfFinance(Request $request)
    {
        $start = Carbon::parse($request->input('start', Carbon::now()->startOfMonth()->toDateString()))->startOfDay();
        $end = Carbon::parse($request->input('end', Carbon::now()->toDateString()))->endOfDay();
        $payments = Payment::with(['order', 'user'])
            ->where('status', 'Verified')
            ->whereBetween('created_at', [$start, $end])
            ->orderByDesc('id')
            ->get();
        $total = $payments->sum('amount');

        $pdf = Pdf::loadView('reports.admin.pdf_finance', compact('payments', 'total', 'start', 'end'));
        return $pdf->download('laporan-keuangan-' . date('Y-m-d-His') . '.pdf');
    }

    public function exportRentals(Request $request)
    {
        $start = Carbon::parse($request->input('start', Carbon::now()->startOfMonth()->toDateString()))->startOfDay();
        $end = Carbon::parse($request->input('end', Carbon::now()->toDateString()))->endOfDay();
        $transactions = Transaction::with(['user', 'toy', 'order'])
            ->whereBetween('tanggal_sewa', [$start, $end])
            ->orderByDesc('id')
            ->get();

        $filename = "laporan-penyewaan-" . date('Y-m-d-His') . ".csv";
        $handle = fopen('php://output', 'w');

        return response()->stream(function () use ($handle, $transactions) {
            fputcsv($handle, ['Waktu Sewa', 'User', 'Mainan', 'Status', 'Jatuh Tempo', 'Tgl Kembali', 'Denda', 'Order ID']);
            foreach ($transactions as $t) {
                fputcsv($handle, [
                    $t->tanggal_sewa,
                    $t->user->name ?? '-',
                    $t->toy->nama ?? '-',
                    $t->status,
                    $t->due_date,
                    $t->tanggal_kembali,
                    $t->penalty_amount,
                    $t->order_id
                ]);
            }
            fclose($handle);
        }, 200, [
            'Content-Type' => 'text/csv',
            'Content-Disposition' => "attachment; filename=\"$filename\"",
        ]);
    }

    public function exportPdfRentals(Request $request)
    {
        $start = Carbon::parse($request->input('start', Carbon::now()->startOfMonth()->toDateString()))->startOfDay();
        $end = Carbon::parse($request->input('end', Carbon::now()->toDateString()))->endOfDay();
        $transactions = Transaction::with(['user', 'toy', 'order'])
            ->whereBetween('tanggal_sewa', [$start, $end])
            ->orderByDesc('id')
            ->get();
        
        $rentCount = $transactions->count();
        $returnCount = Transaction::where('status', 'kembali')
            ->whereBetween('tanggal_kembali', [$start, $end])
            ->count();
        $penaltyTotal = Transaction::whereBetween('tanggal_kembali', [$start, $end])->sum('penalty_amount');

        $pdf = Pdf::loadView('reports.admin.pdf_rentals', compact('transactions', 'rentCount', 'returnCount', 'penaltyTotal', 'start', 'end'));
        return $pdf->download('laporan-penyewaan-' . date('Y-m-d-His') . '.pdf');
    }
}
