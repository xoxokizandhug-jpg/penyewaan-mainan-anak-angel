<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('menu_permissions', function (Blueprint $table) {
            $table->id();
            $table->string('role'); // super_admin, admin, user
            $table->string('menu_name'); // dashboard, notifications, categories, toys, packages, payments, orders, shipping, transactions, reports, logs, users
            $table->boolean('can_access')->default(false);
            $table->timestamps();

            $table->unique(['role', 'menu_name']);
        });

        // Seed initial permissions
        $roles = ['super_admin', 'admin', 'user'];
        $menus = [
            'dashboard', 
            'notifications', 
            'users', // super_admin only initially
            'categories', 
            'toys', 
            'packages', 
            'payments', 
            'orders', 
            'shipping', 
            'transactions', 
            'reports', 
            'logs'
        ];

        $data = [];
        foreach ($roles as $role) {
            foreach ($menus as $menu) {
                $access = false;
                if ($role === 'super_admin') {
                    $access = true;
                } elseif ($role === 'admin') {
                    // Admin has access to everything except 'users' (initially)
                    $access = ($menu !== 'users');
                } elseif ($role === 'user') {
                    // User has limited access
                    $access = in_array($menu, ['dashboard', 'notifications', 'toys', 'packages', 'transactions', 'orders']); // Basic user menus
                }

                $data[] = [
                    'role' => $role,
                    'menu_name' => $menu,
                    'can_access' => $access,
                    'created_at' => now(),
                    'updated_at' => now(),
                ];
            }
        }
        DB::table('menu_permissions')->insert($data);
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('menu_permissions');
    }
};
