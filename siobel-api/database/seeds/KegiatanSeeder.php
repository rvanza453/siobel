<?php

use Illuminate\Database\Seeder;
use App\Kegiatan;

class KegiatanSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        // SIFAT 1 -> WAJIB
        // SIFAT 2 -> PILIHAN

        Kegiatan::insert([
            // kegiatan rubrik 1
            [
                'indikator_id' => 1,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Bercocok tanam',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 1,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Memilah sampah',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 2,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Memakai batik pada saat kuliah',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 2,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Menggunakan atribut lambang negara pada perangkat pribadi',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 3,
                'tipe_submisi_id' => 3,
                'sifat' => 1,
                'nama' => 'Menyanyikan lagu nasional',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 4,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Berprestasi pada lomba/kompetisi tingkat nasional maupun regional (pada tahun 2020)',
                'max_poin' => 10,
            ],
            [
                'indikator_id' => 5,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Makan makanan tradisional',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 5,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Menggunakan produk Indonesia',
                'max_poin' => 3,
            ],
            

            // Kegiatan rubrik 2
            [
                'indikator_id' => 6,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Menjadi pengurus aktif dalam organisasi kemasyarakatan',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 6,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Menjadi pengurus aktif dalam organisasi keagamaan',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 7,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Memiliki E-KTP / SIM / BPJS',
                'max_poin' => 2,
            ],
            [
                'indikator_id' => 7,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Berkendara dengan kelengkapan standard dan sesuai peraturan lalu lintas',
                'max_poin' => 2,
            ],
            [
                'indikator_id' => 8,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Aktif sebagai pemilih pada pilkada maupun pemilu',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 8,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Aktif sebagai panitia pemilu',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 9,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Mengibarkan bendera merah putih pada tgl 10 November',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 9,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Mengunjungi/ ziarah taman makam pahlawan atau museum',
                'max_poin' => 7,
            ],
            [
                'indikator_id' => 9,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Mengunjungi/ ziarah taman makam pahlawan atau museum',
                'max_poin' => 4,
            ],
            [
                'indikator_id' => 10,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Belanja menggunakan rupiah',
                'max_poin' => 2,
            ],
            [
                'indikator_id' => 10,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Melaksanakan kegiatan wirausaha',
                'max_poin' => 5,
            ],


            // Kegiatan rubrik 3
            [
                'indikator_id' => 11,
                'tipe_submisi_id' => 3,
                'sifat' => 1,
                'nama' => 'Melafalkan sila-sila pancasila',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 12,
                'tipe_submisi_id' => 3,
                'sifat' => 1,
                'nama' => 'Membaca kitab suci agama yang dianut',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 13,
                'tipe_submisi_id' => 3,
                'sifat' => 1,
                'nama' => 'Memiliki pertemanan dengan yang berbeda suku maupun agama',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 14,
                'tipe_submisi_id' => 3,
                'sifat' => 1,
                'nama' => '(Bebas, silakan tentukan sendiri sila berapa yang anda pilih)',
                'max_poin' => 5,
            ],


            // kegiatan rubrik 4
            [
                'indikator_id' => 15,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Membuat artikel bertema bela negara yang dimuat di media cetak / elektronik',
                'max_poin' => 9,
            ],
            [
                'indikator_id' => 15,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Membuat artikel bertema bela negara yang dimuat di blog pribadi',
                'max_poin' => 4,
            ],
            [
                'indikator_id' => 16,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Ikut serta dalam kegiatan siskamling',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 16,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Ikut serta dalam kegiatan gugus covid',
                'max_poin' => 7,
            ],
            [
                'indikator_id' => 16,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Ikut serta kegiatan anti narkoba',
                'max_poin' => 7,
            ],
            [
                'indikator_id' => 17,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Kampanye poster bela negara di akun medsos pribadi masing-masing',
                'max_poin' => 4,
            ],
            [
                'indikator_id' => 17,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Menjadi pengurus organisasi lingkungan / masyarakat',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 18,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Menjadi tutor pembelajaran',
                'max_poin' => 5,
            ],
            [
                'indikator_id' => 18,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Aktif donor darah',
                'max_poin' => 8,
            ],
            [
                'indikator_id' => 18,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Relawan bencana alam',
                'max_poin' => 10,
            ],
            [
                'indikator_id' => 19,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Menolong orang lain tanpa pamrih atau imbalan apapun juga',
                'max_poin' => 3,
            ],


            // Kegiatan rubriks 5
            [
                'indikator_id' => 20,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Menunjukkan prestasi dari bidang/ ilmu yang di pelajarinya',
                'max_poin' => 8,
            ],
            [
                'indikator_id' => 21,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Aktivitas besama keluarga',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 22,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Menunjukkan keaktifandalam kegiatan keagamaan sesuai agama yang dianut/ diyakini',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 23,
                'tipe_submisi_id' => 3,
                'sifat' => 2,
                'nama' => 'Olah raga joging / berlari',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 23,
                'tipe_submisi_id' => 3,
                'sifat' => 2,
                'nama' => 'Olah raga joging / berlari',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 23,
                'tipe_submisi_id' => 3,
                'sifat' => 2,
                'nama' => 'Olah raga push up',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 23,
                'tipe_submisi_id' => 3,
                'sifat' => 2,
                'nama' => 'Olah raga lain',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 24,
                'tipe_submisi_id' => 1,
                'sifat' => 1,
                'nama' => 'Menggunakan masker ketika bepergian',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 24,
                'tipe_submisi_id' => 1,
                'sifat' => 2,
                'nama' => 'Gemar mengkonsumsimakanan sehat / buah / sayuran (khususnya produk lokal Indonesia)',
                'max_poin' => 3,
            ],
            [
                'indikator_id' => 25,
                'tipe_submisi_id' => 3,
                'sifat' => 2,
                'nama' => 'Melakukan kegiatan / praktek gerakan baris berbaris perorangan atau melakukan kegiatan yg didasari sikap PBB. (contohnya: berdiri dg sikap sempurna saat mendengarkan lagu kebangsaan) atau pratek memimpin orang lain melakukan baris berbaris',
                'max_poin' => 3,
            ],
        ]);
    }
}
