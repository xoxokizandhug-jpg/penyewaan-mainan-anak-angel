<!DOCTYPE html>
<html>
<head>
    <title>Laporan Keuangan</title>
    <style>
        body { font-family: sans-serif; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #000; padding: 8px; font-size: 12px; }
        th { background-color: #f2f2f2; }
        .header { text-align: center; margin-bottom: 20px; }
        .summary { margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="header">
        <h2>Laporan Keuangan</h2>
        <p>Periode: {{ \Carbon\Carbon::parse($start)->format('d M Y') }} - {{ \Carbon\Carbon::parse($end)->format('d M Y') }}</p>
    </div>

    <div class="summary">
        <strong>Total Pemasukan:</strong> Rp {{ number_format($total, 0, ',', '.') }}
    </div>

    <table>
        <thead>
            <tr>
                <th>Waktu</th>
                <th>Order ID</th>
                <th>User</th>
                <th>Metode</th>
                <th>Jumlah</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            @foreach($payments as $p)
            <tr>
                <td>{{ \Carbon\Carbon::parse($p->created_at)->format('d M Y H:i') }}</td>
                <td>#{{ $p->order_id }}</td>
                <td>{{ $p->user->name ?? $p->user->email ?? '-' }}</td>
                <td>{{ ucfirst(str_replace('_', ' ', $p->method)) }}</td>
                <td>Rp {{ number_format($p->amount, 0, ',', '.') }}</td>
                <td>{{ $p->status }}</td>
            </tr>
            @endforeach
        </tbody>
    </table>
</body>
</html>