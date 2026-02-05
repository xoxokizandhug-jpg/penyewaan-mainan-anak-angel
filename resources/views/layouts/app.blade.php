@php
    $permissions = \App\Models\MenuPermission::where('role', Auth::user()->role)->pluck('can_access', 'menu_name')->toArray();
    
    // Helper function to check permission
    $canAccess = function($menu) use ($permissions) {
        return isset($permissions[$menu]) && $permissions[$menu];
    };
@endphp

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>@yield('title', 'UKK - Sewa Mainan')</title>

  <!-- Bootstrap 5 CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- FontAwesome -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <!-- DataTables -->
  <link href="https://cdn.datatables.net/1.13.4/css/dataTables.bootstrap5.min.css" rel="stylesheet">
  <!-- Select2 -->
  <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />

  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

  <style>
      :root {
          --primary-color: #435ebe;
          --secondary-color: #6c757d;
          --sidebar-bg: #ffffff;
          --sidebar-text: #25396f;
          --bg-color: #f2f7ff;
      }

      body {
          background-color: var(--bg-color);
          font-family: 'Poppins', sans-serif;
          color: #2b3445;
          font-size: 0.95rem;
      }

      /* Sidebar Styling */
      .sidebar {
          background-color: var(--sidebar-bg);
          min-height: 100vh;
          box-shadow: 0 0 15px rgba(0,0,0,0.05);
          padding-top: 2rem;
          z-index: 100;
      }

      .sidebar .text-center h4 {
          color: var(--primary-color);
          font-weight: 700;
          letter-spacing: 1px;
          margin-bottom: 2rem;
      }

      .sidebar a {
          color: #7c8db5;
          text-decoration: none;
          display: block;
          padding: 12px 25px;
          margin: 5px 15px;
          border-radius: 10px;
          transition: all 0.3s ease;
          font-weight: 500;
          border-bottom: none; /* Remove old border */
      }

      .sidebar a:hover {
          background-color: #f0f3ff;
          color: var(--primary-color);
          padding-left: 25px; /* No indent shift */
          border-left: none;
      }

      .sidebar a.active {
          background-color: var(--primary-color);
          color: white;
          box-shadow: 0 5px 10px rgba(67, 94, 190, 0.3);
      }
      
      .sidebar a i {
          width: 25px;
          text-align: center;
      }

      /* Navbar Styling */
      .navbar-custom {
          background-color: transparent;
          box-shadow: none;
          padding: 1rem 2rem;
      }

      .navbar-brand {
          color: #2b3445 !important;
          font-weight: 700;
          font-size: 1.5rem;
      }
      
      .navbar-toggler {
          border: none;
          color: #2b3445;
      }
      
      .navbar-toggler-icon {
          background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba(43, 52, 69, 1)' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
      }

      /* Content Area */
      .content-wrapper {
          padding: 0;
          background-color: transparent;
          margin: 0;
          border: none;
          box-shadow: none;
      }
      
      main {
          padding: 20px 30px;
      }

      /* Card Styling */
      .card {
          border: none;
          border-radius: 15px;
          box-shadow: 0 5px 20px rgba(0,0,0,0.03);
          background-color: #fff;
          margin-bottom: 20px;
          transition: transform 0.2s;
      }
      
      .card:hover {
          transform: translateY(-2px);
      }

      .card-header {
          background-color: white;
          border-bottom: 1px solid #f0f0f0;
          padding: 1.5rem;
          border-radius: 15px 15px 0 0 !important;
          font-weight: 600;
      }

      /* Button Styling */
      .btn {
          border-radius: 8px;
          padding: 8px 20px;
          font-weight: 500;
          transition: all 0.3s;
      }

      .btn-primary {
          background-color: var(--primary-color);
          border-color: var(--primary-color);
          box-shadow: 0 3px 6px rgba(67, 94, 190, 0.2);
      }

      .btn-primary:hover {
          background-color: #354a96;
          border-color: #354a96;
          transform: translateY(-1px);
          box-shadow: 0 5px 12px rgba(67, 94, 190, 0.3);
      }
      
      /* Utilities Override */
      .text-primary { color: var(--primary-color) !important; }
      .bg-primary { background-color: var(--primary-color) !important; }
      .btn-outline-primary {
          color: var(--primary-color);
          border-color: var(--primary-color);
      }
      .btn-outline-primary:hover {
          background-color: var(--primary-color);
          color: white;
      }

      .page-header {
          margin-bottom: 2rem;
          border-bottom: none;
          padding-bottom: 0;
      }
      
      .page-header h2 {
          font-weight: 700;
          color: #2b3445;
      }
      
      /* Scrollbar */
      ::-webkit-scrollbar {
          width: 6px;
      }
      ::-webkit-scrollbar-track {
          background: #f1f1f1; 
      }
      ::-webkit-scrollbar-thumb {
          background: #ccc; 
          border-radius: 10px;
      }
      ::-webkit-scrollbar-thumb:hover {
          background: #aaa; 
      }
  </style>
</head>

<body>

<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav id="sidebarMenu" class="col-md-3 col-lg-2 d-md-block sidebar collapse">
            <div class="position-sticky pt-3">
                <div class="text-center mb-4">
                     <h4>Sewa Toys</h4>
                </div>
                
                <ul class="list-unstyled">
                    @if(Auth::check())
                    
                        @if($canAccess('dashboard'))
                        <li>
                            <a href="{{ route(Auth::user()->role . '.dashboard') }}" class="{{ Request::routeIs('*.dashboard') ? 'active' : '' }}">
                                <i class="fas fa-tachometer-alt me-2"></i> Dashboard
                            </a>
                        </li>
                        @endif

                        @if($canAccess('notifications'))
                        <li>
                            <a href="{{ route(Auth::user()->role . '.notifications') }}" class="{{ Request::routeIs('*.notifications') ? 'active' : '' }}">
                                <i class="fas fa-bell me-2"></i> Notifikasi
                            </a>
                        </li>
                        @endif

                        @if(Auth::user()->role === 'super_admin')
                        <li>
                            <a href="{{ route('super_admin.access_control.index') }}" class="{{ Request::routeIs('super_admin.access_control.index') ? 'active' : '' }}">
                                <i class="fas fa-user-shield me-2"></i> Hak Akses
                            </a>
                        </li>
                        @endif

                        @if($canAccess('users'))
                        <li>
                            <a href="{{ route(Auth::user()->role == 'super_admin' ? 'super_admin.users' : 'users') }}" class="{{ Request::routeIs('*.users*') ? 'active' : '' }}">
                                <i class="fas fa-users me-2"></i> Kelola User
                            </a>
                        </li>
                        @endif

                        @if($canAccess('categories'))
                        <li>
                            <a href="{{ route(Auth::user()->role . '.categories') }}" class="{{ Request::routeIs('*.categories*') ? 'active' : '' }}">
                                <i class="fas fa-tags me-2"></i> Kelola Kategori
                            </a>
                        </li>
                        @endif

                        @if($canAccess('toys'))
                        <li>
                            <a href="{{ route(Auth::user()->role == 'user' ? 'user.catalog' : Auth::user()->role . '.toys') }}" class="{{ Request::routeIs('*.toys*') || Request::routeIs('*.catalog') || Request::routeIs('*.rent') ? 'active' : '' }}">
                                <i class="fas fa-gamepad me-2"></i> {{ Auth::user()->role == 'user' ? 'Katalog Mainan' : 'Kelola Mainan' }}
                            </a>
                        </li>
                        @endif

                        @if($canAccess('packages'))
                        <li>
                            <a href="{{ route(Auth::user()->role == 'user' ? 'user.packages.catalog' : Auth::user()->role . '.packages') }}" class="{{ Request::routeIs('*.packages*') ? 'active' : '' }}">
                                <i class="fas fa-box me-2"></i> {{ Auth::user()->role == 'user' ? 'Paket Sewa' : 'Kelola Paket' }}
                            </a>
                        </li>
                        @endif

                        @if(Auth::user()->role == 'user' && $canAccess('orders'))
                        <li>
                            <a href="{{ route('user.cart') }}" class="{{ Request::routeIs('user.cart') ? 'active' : '' }}">
                                <i class="fas fa-shopping-cart me-2"></i> Keranjang
                            </a>
                        </li>
                        <li>
                            <a href="{{ route('user.history') }}" class="{{ Request::routeIs('user.history') ? 'active' : '' }}">
                                <i class="fas fa-history me-2"></i> Riwayat Sewa
                            </a>
                        </li>
                        @endif

                        @if($canAccess('payments'))
                        <li>
                            <a href="{{ route(Auth::user()->role . '.payments') }}" class="{{ Request::routeIs('*.payments*') ? 'active' : '' }}">
                                <i class="fas fa-money-bill-wave me-2"></i> Pembayaran
                            </a>
                        </li>
                        @endif

                        @if($canAccess('orders'))
                        <li>
                            <a href="{{ route(Auth::user()->role . '.orders') }}" class="{{ Request::routeIs('*.orders*') ? 'active' : '' }}">
                                <i class="fas fa-clipboard-list me-2"></i> Orders
                            </a>
                        </li>
                        @endif

                        @if($canAccess('shipping'))
                        <li>
                            <a href="{{ route(Auth::user()->role == 'admin' ? 'admin.shippings' : 'super_admin.shippings') }}" class="{{ Request::routeIs('*.shippings*') ? 'active' : '' }}">
                                <i class="fas fa-truck me-2"></i> Pengiriman
                            </a>
                        </li>
                        @endif

                        @if($canAccess('transactions'))
                        <li>
                            <a href="{{ route(Auth::user()->role == 'user' ? 'user.history' : Auth::user()->role . '.transactions') }}" class="{{ Request::routeIs('*.transactions*') ? 'active' : '' }}">
                                <i class="fas fa-exchange-alt me-2"></i> Transaksi
                            </a>
                        </li>
                        @endif

                        @if($canAccess('reports'))
                        <li>
                            <a href="{{ route(Auth::user()->role == 'admin' ? 'admin.reports.finance' : 'super_admin.reports.finance') }}" class="{{ Request::routeIs('*.reports*') ? 'active' : '' }}">
                                <i class="fas fa-chart-line me-2"></i> Laporan
                            </a>
                        </li>
                        @endif

                        @if($canAccess('logs'))
                        <li>
                            <a href="{{ route(Auth::user()->role . '.logs') }}" class="{{ Request::routeIs('*.logs*') ? 'active' : '' }}">
                                <i class="fas fa-file-alt me-2"></i> Log Aktivitas
                            </a>
                        </li>
                        @endif

                    @endif
                    
                    <li>
                        <form action="{{ route('logout') }}" method="POST" class="w-100">
                            @csrf
                            <button type="submit" class="btn btn-link w-100 text-start" style="color: #7c8db5; text-decoration: none; padding: 12px 25px; margin: 5px 15px; font-weight: 500;">
                                <i class="fas fa-sign-out-alt me-2"></i> Logout
                            </button>
                        </form>
                    </li>
                </ul>
            </div>
        </nav>

        <!-- Main Content -->
        <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
            <!-- Header -->
            <nav class="navbar navbar-expand-md navbar-dark navbar-custom mb-3 rounded-bottom">
                <div class="container-fluid">
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#sidebarMenu" aria-controls="sidebarMenu" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <span class="navbar-brand mb-0 h1">@yield('header_title', 'To-Do List')</span>
                    <div class="ms-auto text-muted">
                         @yield('header_subtitle', 'UKK')
                    </div>
                </div>
            </nav>

            <div class="content-wrapper">
                @yield('content')
            </div>
        </main>
    </div>
</div>

<!-- Scripts -->
<script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.min.js"></script>
<script src="https://cdn.datatables.net/1.13.4/js/dataTables.bootstrap5.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
<script>
    $(document).ready(function() {
        // Init plugins if elements exist, can be overridden in child views
        if($('.select2').length > 0) {
            $('.select2').select2();
        }
        if($('.datatable').length > 0) {
            $('.datatable').DataTable();
        }
    });
</script>
@stack('scripts')
</body>
</html>
