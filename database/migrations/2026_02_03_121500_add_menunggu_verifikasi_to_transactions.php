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
        DB::statement("ALTER TABLE transactions MODIFY COLUMN status ENUM('sewa', 'kembali', 'menunggu_pembayaran', 'menunggu_verifikasi', 'dibatalkan') NOT NULL DEFAULT 'sewa'");
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        DB::statement("ALTER TABLE transactions MODIFY COLUMN status ENUM('sewa', 'kembali', 'menunggu_pembayaran', 'dibatalkan') NOT NULL DEFAULT 'sewa'");
    }
};
