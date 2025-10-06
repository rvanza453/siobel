<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\User; // Perhatikan namespace model User Anda
use App\Dosen; // Perhatikan namespace model Dosen Anda
use App\Mahasiswa; // Perhatikan namespace model Mahasiswa Anda
use Illuminate\Support\Facades\Hash;

class UserDummy extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        // Data untuk model User
        $usersData = [
            [
                'role_id' => 1,
                'email' => "siobeladmin@gmail.com",
                'password' => Hash::make('admin')
            ],
            [
                'role_id' => 2,
                'email' => "dosen1@gmail.com",
                'password' => Hash::make('dosen1')
            ],
            [
                'role_id' => 2,
                'email' => "dosen2@gmail.com",
                'password' => Hash::make('dosen2')
            ],
            [
                'role_id' => 3,
                'email' => "mahasiswa1@gmail.com",
                'password' => Hash::make('maha1')
            ],
            [
                'role_id' => 3,
                'email' => "mahasiswa2@gmail.com",
                'password' => Hash::make('maha2')
            ],
        ];

        // Loop melalui data user dan buat/perbarui jika tidak ada
        foreach ($usersData as $userData) {
            User::firstOrCreate(
                ['email' => $userData['email']], // Kriteria untuk menemukan data yang sudah ada
                $userData                         // Data untuk dibuat jika tidak ditemukan
            );
        }

        // Data untuk model Dosen
        $dosensData = [
            [
                'user_id' => User::where('email', 'dosen1@gmail.com')->first()->id, // Ambil user_id dari user yang sudah ada
                'jurusan_id' => 2,
                'nama' => "dosen 1",
                'nidn' => 11111
            ],
            [
                'user_id' => User::where('email', 'dosen2@gmail.com')->first()->id, // Ambil user_id dari user yang sudah ada
                'jurusan_id' => 3,
                'nama' => "dosen 2",
                'nidn' => 22222
            ],
        ];

        // Loop melalui data dosen
        foreach ($dosensData as $dosenData) {
            Dosen::firstOrCreate(
                ['nidn' => $dosenData['nidn']], // Kriteria unik untuk Dosen
                $dosenData
            );
        }


        // Data untuk model Mahasiswa
        $mahasiswasData = [
            [
                'user_id' => User::where('email', 'mahasiswa1@gmail.com')->first()->id, // Ambil user_id dari user yang sudah ada
                'jurusan_id' => 4,
                'nama' => "mahasiswa 1",
                'npm' => 101010101
            ],
            [
                'user_id' => User::where('email', 'mahasiswa2@gmail.com')->first()->id, // Ambil user_id dari user yang sudah ada
                'jurusan_id' => 5,
                'nama' => "mahaiswa 2",
                'npm' => 202020202
            ],
        ];

        // Loop melalui data mahasiswa
        foreach ($mahasiswasData as $mahasiswaData) {
            Mahasiswa::firstOrCreate(
                ['npm' => $mahasiswaData['npm']], // Kriteria unik untuk Mahasiswa
                $mahasiswaData
            );
        }
    }
}