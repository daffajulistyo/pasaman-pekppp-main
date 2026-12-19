<?php

namespace Tests\Feature;

use App\Models\Evaluation;
use App\Models\EvaluationPeriod;
use App\Models\Opd;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class OpdMenuTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        $this->seed(\Database\Seeders\PekpppMasterDataSeeder::class);
    }

    public function test_unit_layanan_tidak_melihat_menu_peringkat_dan_label_laporan_hasil(): void
    {
        $this->actingAs(User::where('role', 'opd')->firstOrFail())
            ->get(route('dashboard'))
            ->assertOk()
            ->assertDontSee('Peringkat IPP')
            ->assertDontSee('Laporan &amp; Hasil', false)
            ->assertDontSee('Papan Peringkat');
    }

    public function test_admin_tetap_melihat_menu_peringkat(): void
    {
        $this->actingAs(User::where('role', 'admin')->firstOrFail())
            ->get(route('evaluations.index'))
            ->assertOk()
            ->assertSee('Peringkat IPP')
            ->assertSee('Laporan &amp; Hasil', false);
    }

    public function test_papan_peringkat_tertutup_untuk_unit_layanan(): void
    {
        $this->actingAs(User::where('role', 'opd')->firstOrFail())
            ->get(route('peringkat.index'))
            ->assertForbidden();
    }

    public function test_papan_peringkat_hanya_menampilkan_opd_kecamatan_dan_blud(): void
    {
        $this->assertSame(['opd', 'kecamatan', 'blud'], array_keys(Opd::categories()));
        foreach ([
            'Puskesmas Kumpulan',
            'Rumah Sakit Umum Daerah Tuanku Imam Bonjol',
            'Rumah Sakit Umum Daerah Tuanku Rao',
            'Perumda Tirta Saiyo',
        ] as $name) {
            $this->assertSame('blud', Opd::where('name', $name)->value('category'));
        }

        $nagari = Opd::create(['name' => 'Nagari Uji', 'category' => 'nagari']);
        $blud = Opd::where('name', 'Puskesmas Kumpulan')->firstOrFail();

        Evaluation::create([
            'opd_id' => $nagari->id,
            'year' => EvaluationPeriod::activeYear(),
            'final_score_ipp' => 4.5,
        ]);
        Evaluation::create([
            'opd_id' => $blud->id,
            'year' => EvaluationPeriod::activeYear(),
            'final_score_ipp' => 4.0,
        ]);

        $this->actingAs(User::where('role', 'admin')->firstOrFail())
            ->get(route('peringkat.index'))
            ->assertOk()
            ->assertSee('Puskesmas Kumpulan')
            ->assertSee('BLUD')
            ->assertDontSee('Nagari Uji');
    }

    public function test_migrasi_mengelompokkan_unit_layanan_lama_ke_blud(): void
    {
        foreach ([
            'Puskesmas Contoh',
            'Rumah Sakit Contoh',
            'Perumda Air Contoh',
            'PDAM Contoh',
            'Perusahaan Daerah Air Minum',
        ] as $name) {
            Opd::create(['name' => $name, 'category' => 'opd']);
        }

        $migration = require database_path('migrations/2026_12_19_000002_reclassify_blud_units.php');
        $migration->up();

        foreach ([
            'Puskesmas Contoh',
            'Rumah Sakit Contoh',
            'Perumda Air Contoh',
            'PDAM Contoh',
            'Perusahaan Daerah Air Minum',
        ] as $name) {
            $this->assertSame('blud', Opd::where('name', $name)->value('category'));
        }
    }
}
