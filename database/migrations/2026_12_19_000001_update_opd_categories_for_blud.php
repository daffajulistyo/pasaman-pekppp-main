<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('opds', function (Blueprint $table) {
            $table->string('category')->default('opd')->change();
        });

        DB::table('opds')->where('category', 'puskesmas')->update(['category' => 'blud']);
        DB::table('opds')->where('name', 'like', 'Rumah Sakit%')->update(['category' => 'blud']);
        DB::table('opds')
            ->where('name', 'Perusahaan Daerah Air Minum')
            ->update(['name' => 'Perumda Tirta Saiyo', 'category' => 'blud']);
        DB::table('opds')->where('name', 'Perumda Tirta Saiyo')->update(['category' => 'blud']);
    }

    public function down(): void
    {
        DB::table('opds')->where('name', 'like', 'Puskesmas%')->update(['category' => 'puskesmas']);
        DB::table('opds')
            ->where('name', 'Perumda Tirta Saiyo')
            ->update(['name' => 'Perusahaan Daerah Air Minum', 'category' => 'opd']);
        DB::table('opds')->where('category', 'blud')->update(['category' => 'opd']);

        Schema::table('opds', function (Blueprint $table) {
            $table->enum('category', ['opd', 'puskesmas', 'kecamatan', 'nagari'])->default('opd')->change();
        });
    }
};
