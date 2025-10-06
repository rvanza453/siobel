<?php

use Illuminate\Database\Seeder;
use App\Fakultas;

class FakultasSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        Fakultas::insert([
            [
                'nama' => "Ekonomi dan Bisnis",
            ],
            [
                'nama' => "Pertanian",
            ],
            [
                'nama' => "Teknik",
            ],
            [
                'nama' => "Ilmu sosial dan Ilmu Politik",
            ],
            [
                'nama' => "Arsitektur dan Desain",
            ],
            [
                'nama' => "Hukum",
            ],
            [
                'nama' => "Ilmu Komputer",
            ],
        ]);
    }
}
