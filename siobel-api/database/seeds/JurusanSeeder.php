<?php

use Illuminate\Database\Seeder;
use App\Jurusan;

class JurusanSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        Jurusan::insert([
            [
                'fakultas_id' => "1",
                'kode' => "011",
                'nama' => "Ekonomi Pembangunan",
            ],
            [
                'fakultas_id' => "1",
                'kode' => "012",
                'nama' => "Manajemen",
            ],
            [
                'fakultas_id' => "1",
                'kode' => "013",
                'nama' => "Akuntansi",
            ],
            [
                'fakultas_id' => "2",
                'kode' => "024",
                'nama' => "Agriteknologi",
            ],
            [
                'fakultas_id' => "2",
                'kode' => "025",
                'nama' => "Agribisnis",
            ],
            [
                'fakultas_id' => "3",
                'kode' => "031",
                'nama' => "Teknik Kimia",
            ],
            [
                'fakultas_id' => "3",
                'kode' => "032",
                'nama' => "Teknik Industri",
            ],
            [
                'fakultas_id' => "3",
                'kode' => "033",
                'nama' => "Teknologi Pangan",
            ],
            [
                'fakultas_id' => "3",
                'kode' => "034",
                'nama' => "Teknik Lingkungan",
            ],
            [
                'fakultas_id' => "3",
                'kode' => "035",
                'nama' => "Teknik Sipil",
            ],
            [
                'fakultas_id' => "4",
                'kode' => "041",
                'nama' => "Administrasi Publik",
            ],
            [
                'fakultas_id' => "4",
                'kode' => "042",
                'nama' => "Administrasi Bisnis",
            ],
            [
                'fakultas_id' => "4",
                'kode' => "043",
                'nama' => "Ilmu Komunikasi",
            ],
            [
                'fakultas_id' => "4",
                'kode' => "044",
                'nama' => "Hubungan Internasional",
            ],
            [
                'fakultas_id' => "5",
                'kode' => "051",
                'nama' => "Arsitektur",
            ],
            [
                'fakultas_id' => "5",
                'kode' => "052",
                'nama' => "Desain Komunikasi Visual",
            ],
            [
                'fakultas_id' => "6",
                'kode' => "071",
                'nama' => "Ilmu Hukum",
            ],
            [
                'fakultas_id' => "7",
                'kode' => "081",
                'nama' => "Informatika",
            ],
            [
                'fakultas_id' => "7",
                'kode' => "082",
                'nama' => "Sistem Informasi",
            ],
        ]);
    }
}
