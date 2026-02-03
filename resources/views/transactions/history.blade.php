@extends('layouts.app')

@section('title', 'Riwayat Sewa')
@section('header_title', 'Riwayat Sewa')
@section('header_subtitle', 'Daftar Mainan yang Anda Sewa')

@section('content')
<div class="row">
    <div class="col-md-12">
        <div class="card bg-white">
            <div class="card-header">
                <h5 class="card-title">Riwayat Transaksi</h5>
            </div>
            <div class="card-body">
                @if(session('success'))
                    <div class="alert alert-success">{{ session('success') }}</div>
                @endif
                <div class="table-responsive">
                    <table class="table table-striped table-hover">
                        <thead>
                            <tr>
                                <th>No</th>
                                <th>Nama Mainan</th>
                                <th>Tanggal Sewa</th>
                                <th>Tanggal Kembali</th>
                                <th>Status</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            @forelse($transactions as $index => $transaction)
                            <tr>
                                <td>{{ $index + 1 }}</td>
                                <td>{{ $transaction->toy->nama }}</td>
                                <td>{{ \Carbon\Carbon::parse($transaction->tanggal_sewa)->format('d M Y') }}</td>
                                <td>
                                    @if($transaction->tanggal_kembali)
                                        {{ \Carbon\Carbon::parse($transaction->tanggal_kembali)->format('d M Y') }}
                                    @else
                                        -
                                    @endif
                                </td>
                                <td>
                                    @if($transaction->status == 'sewa')
                                        <span class="badge bg-primary">Sedang Disewa</span>
                                    @elseif($transaction->status == 'menunggu_pembayaran')
                                        <span class="badge bg-warning text-dark">Menunggu Pembayaran</span>
                                    @elseif($transaction->status == 'menunggu_verifikasi')
                                        <span class="badge bg-info text-dark">Menunggu Verifikasi</span>
                                    @elseif($transaction->status == 'kembali')
                                        <span class="badge bg-success">Sudah Dikembalikan</span>
                                    @elseif($transaction->status == 'dibatalkan')
                                        <span class="badge bg-danger">Dibatalkan</span>
                                    @else
                                        <span class="badge bg-secondary">{{ ucfirst($transaction->status) }}</span>
                                    @endif
                                </td>
                                <td>
                                    @if($transaction->status == 'menunggu_pembayaran' && $transaction->order_id)
                                        <a href="{{ route('user.orders.pay', $transaction->order_id) }}" class="btn btn-sm btn-primary">Bayar Sekarang</a>
                                    @else
                                        -
                                    @endif
                                </td>
                            </tr>
                            @empty
                            <tr>
                                <td colspan="5" class="text-center">Belum ada riwayat sewa.</td>
                            </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
