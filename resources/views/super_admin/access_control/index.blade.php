@extends('layouts.app')

@section('title', 'Hak Akses Menu')

@section('content')
<div class="content">
    <div class="page-header">
        <div class="page-title">
            <h4>Hak Akses Menu</h4>
            <h6>Manajemen Hak Akses Menu Aplikasi</h6>
        </div>
    </div>

    @if(session('success'))
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        {{ session('success') }}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
    @endif

    <div class="card">
        <div class="card-body">
            <div class="table-top">
                <div class="search-set">
                    <div class="search-path">
                        <a class="btn btn-filter" id="filter_search">
                            <i class="fas fa-filter" style="color: black;"></i>
                            <span><i class="fas fa-times" style="color: black;"></i></span>
                        </a>
                    </div>
                </div>
            </div>

            <form action="{{ route('super_admin.access_control.update') }}" method="POST">
                @csrf
                <div class="table-responsive">
                    <table class="table datanew">
                        <thead>
                            <tr>
                                <th>Level</th>
                                @foreach($menus as $menu)
                                    <th class="text-center">{{ ucfirst($menu) }}</th>
                                @endforeach
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($roles as $role)
                            <tr>
                                <td class="fw-bold">{{ ucfirst(str_replace('_', ' ', $role)) }}</td>
                                @foreach($menus as $menu)
                                <td class="text-center">
                                    <div class="status-toggle d-flex justify-content-center">
                                        <input type="checkbox" id="{{ $role }}_{{ $menu }}" class="check" name="permissions[{{ $role }}][{{ $menu }}]" value="1" {{ $matrix[$role][$menu] ? 'checked' : '' }}>
                                        <label for="{{ $role }}_{{ $menu }}" class="checktoggle"></label>
                                    </div>
                                </td>
                                @endforeach
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
                <div class="col-12 mt-4 text-end">
                    <button type="submit" class="btn btn-submit btn-primary">Simpan Hak Akses</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
