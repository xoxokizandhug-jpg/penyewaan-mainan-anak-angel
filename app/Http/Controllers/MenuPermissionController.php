<?php

namespace App\Http\Controllers;

use App\Models\MenuPermission;
use Illuminate\Http\Request;

class MenuPermissionController extends Controller
{
    public function index()
    {
        $permissions = MenuPermission::all();
        $roles = ['super_admin', 'admin', 'user'];
        $menus = [
            'dashboard', 'notifications', 'users', 'categories', 'toys', 
            'packages', 'payments', 'orders', 'shipping', 'transactions', 
            'reports', 'logs'
        ];

        // Format data for the view: [role][menu_name] = boolean
        $matrix = [];
        foreach ($roles as $role) {
            foreach ($menus as $menu) {
                $permission = $permissions->where('role', $role)->where('menu_name', $menu)->first();
                $matrix[$role][$menu] = $permission ? $permission->can_access : false;
            }
        }

        return view('super_admin.access_control.index', compact('matrix', 'roles', 'menus'));
    }

    public function update(Request $request)
    {
        $data = $request->input('permissions', []);

        foreach ($data as $role => $menus) {
            foreach ($menus as $menuName => $value) {
                MenuPermission::updateOrCreate(
                    ['role' => $role, 'menu_name' => $menuName],
                    ['can_access' => (bool)$value]
                );
            }
        }

        // Also handle unchecked boxes (which won't be sent in the request)
        // We iterate over all known roles and menus and set to false if not present in request
        $allRoles = ['super_admin', 'admin', 'user'];
        $allMenus = [
            'dashboard', 'notifications', 'users', 'categories', 'toys', 
            'packages', 'payments', 'orders', 'shipping', 'transactions', 
            'reports', 'logs'
        ];

        foreach ($allRoles as $role) {
            foreach ($allMenus as $menu) {
                if (!isset($data[$role][$menu])) {
                     MenuPermission::updateOrCreate(
                        ['role' => $role, 'menu_name' => $menu],
                        ['can_access' => false]
                    );
                }
            }
        }

        return redirect()->back()->with('success', 'Hak akses berhasil diperbarui.');
    }
}
