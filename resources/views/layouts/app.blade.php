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

  <style>
      body {
          background-color: #f3e5f5; /* Light purple background - simple/plain */
          font-family: sans-serif; /* Generic font */
      }
      .navbar-custom {
          background-color: #7b1fa2; /* Purple header */
      }
      .navbar-brand, .nav-link {
          color: white !important;
      }
      .sidebar {
          background-color: #4a148c; /* Dark purple sidebar */
          min-height: 100vh;
          color: white;
          padding-top: 1rem;
      }
      .sidebar a {
          color: #e1bee7;
          text-decoration: none;
          display: block;
          padding: 10px 15px;
          border-bottom: 1px solid #6a1b9a;
      }
      .sidebar a:hover, .sidebar a.active {
          background-color: #8e24aa;
          color: white;
      }
      .content-wrapper {
          padding: 20px;
          background-color: #fff;
          margin: 15px;
          border: 1px solid #d1c4e9;
      }
      /* Override bootstrap buttons to be purple */
      .btn-primary {
          background-color: #8e24aa;
          border-color: #7b1fa2;
      }
      .btn-primary:hover {
          background-color: #7b1fa2;
          border-color: #6a1b9a;
      }
      .page-header {
          margin-bottom: 1.5rem;
          border-bottom: 2px solid #e1bee7;
          padding-bottom: 0.5rem;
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
                            <button type="submit" class="btn btn-link w-100 text-start" style="color: #e1bee7; text-decoration: none; padding: 10px 15px;">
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
                    <div class="ms-auto text-white">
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
