<?php

use Illuminate\Database\Seeder;
use App\TipeSubmisi;

class TipeSubmisiSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        TipeSubmisi::insert([
            [
                'nama' => "dokumen",
            ],
            [
                'nama' => "gambar",
            ],
            [
                'nama' => "video",
            ],
        ]);
    }
}
