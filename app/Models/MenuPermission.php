<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MenuPermission extends Model
{
    use HasFactory;

    protected $fillable = [
        'role',
        'menu_name',
        'can_access',
    ];

    protected $casts = [
        'can_access' => 'boolean',
    ];
}
