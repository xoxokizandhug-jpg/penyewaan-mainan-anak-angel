<!DOCTYPE html>
<html>
<head>
    <title>Laporan Penyewaan</title>
    <style>
        body { font-family: sans-serif; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #000; padding: 8px; font-size: 10px; }
        th { background-color: #f2f2f2; }
        .header { text-align: center; margin-bottom: 20px; }
        .summary { margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Laporan Penyewaan</h2>
        <p>Periode: {{ \Carbon\Carbon::parse($start)->format('d M Y') }} - {{ \Carbon\Carbon::parse($end)->format('d M Y') }}</p>
    </div>

    <div class="summary">
        <p><strong>Total Sewa:</strong> {{ $rentCount }} | <strong>Total Kembali:</strong> {{ $returnCount }} | <strong>Total Denda:</strong> Rp {{ number_format($penaltyTotal, 0, ',', '.') }}</p>
    </div>

    <table>
        <thead>
            <tr>
                <th>Waktu Sewa</th>
                <th>User</th>
                <th>Mainan</th>
                <th>Status</th>
                <th>Jatuh Tempo</th>
                <th>Tgl Kembali</th>
                <th>Denda</th>
                <th>Order ID</th>
            </tr>
        </thead>
        <tbody>
            @foreach($transactions as $t)
            <tr>
                <td>{{ \Carbon\Carbon::parse($t->tanggal_sewa)->format('d M Y H:i') }}</td>
                <td>{{ $t->user->name ?? '-' }}</td>
                <td>{{ $t->toy->nama ?? '-' }}</td>
                <td>{{ ucfirst($t->status) }}</td>
                <td>{{ $t->due_date ? \Carbon\Carbon::parse($t->due_date)->format('d M Y') : '-' }}</td>
                <td>{{ $t->tanggal_kembali ? \Carbon\Carbon::parse($t->tanggal_kembali)->format('d M Y') : '-' }}</td>
                <td>Rp {{ number_format($t->penalty_amount ?? 0, 0, ',', '.') }}</td>
                <td>#{{ $t->order_id ?? '-' }}</td>
            </tr>
            @endforeach
        </tbody>
    </table>
</body>
</html>