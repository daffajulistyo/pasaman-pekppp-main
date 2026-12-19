<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        DB::table('opds')
            ->where(function ($query) {
                $query->where('name', 'like', 'Puskesmas%')
                    ->orWhere('name', 'like', 'Rumah Sakit%')
                    ->orWhere('name', 'like', 'Perumda%')
                    ->orWhere('name', 'like', 'PDAM%')
                    ->orWhere('name', 'Perusahaan Daerah Air Minum');
            })
            ->update(['category' => 'blud']);
    }

    public function down(): void
    {
        DB::table('opds')
            ->where('category', 'blud')
            ->where(function ($query) {
                $query->where('name', 'like', 'Puskesmas%')
                    ->orWhere('name', 'like', 'Rumah Sakit%')
                    ->orWhere('name', 'like', 'Perumda%')
                    ->orWhere('name', 'like', 'PDAM%')
                    ->orWhere('name', 'Perusahaan Daerah Air Minum');
            })
            ->update(['category' => 'opd']);
    }
};
