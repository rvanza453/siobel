<?php

use Illuminate\Database\Seeder;
use App\Rubrik;
use App\Indikator;

class RubrikSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        Rubrik::insert([
            [
                'keterangan' => "Nilai Cinta Tanah Air",
            ],
            [
                'keterangan' => "Nilai Kesadaran Berbangsa dan Bernegara",
            ],
            [
                'keterangan' => "Nilai Keyakinan Pancasila Sebagai Ideologi Negara",
            ],
            [
                'keterangan' => "Nilai Rela Berkorban Untuk Bangsa dan Negara",
            ],
            [
                'keterangan' => "Nilai Memiliki Kemampuan Awal Bela Negara",
            ],
        ]);

        Indikator::insert([
            [
                'rubrik_id' => 1,
                'keterangan' => "Menjaga tanah air dan pekarangan serta seluruh ruang wilayah Indonesia",
            ],
            [
                'rubrik_id' => 1,
                'keterangan' => "Jiwa dan raganya bangga sebagai bangsa Indonesia",
            ],
            [
                'rubrik_id' => 1,
                'keterangan' => "Jiwa patriotisme terhadap bangsa dan negaranya",
            ],
            [
                'rubrik_id' => 1,
                'keterangan' => "Menjaga nama baik bangsa dan negara/ Memberikan konstribusi pada kemajuan bangsa dan negara",
            ],
            [
                'rubrik_id' => 1,
                'keterangan' => "Bangga menggunakan hasil produk bangsa Indonesia",
            ],


            [
                'rubrik_id' => 2,
                'keterangan' => "Berpartisipasi aktif dalam organisasi kemasyarakatan, profesi maupun politik",
            ],
            [
                'rubrik_id' => 2,
                'keterangan' => "Menjalankan hak dan kewajiban sebagai warga negara sesuai peraturan perundang-undangan yang berlaku",
            ],
            [
                'rubrik_id' => 2,
                'keterangan' => "Ikut serta dalam pemilihan umum",
            ],
            [
                'rubrik_id' => 2,
                'keterangan' => "Berpikir, bersikap dan berbuat yang terbaik bagi bangsa dan negara",
            ],
            [
                'rubrik_id' => 2,
                'keterangan' => "Berpartisipasi dalam menjaga kedaulatan bangsa dan negara",
            ],


            [
                'rubrik_id' => 3,
                'keterangan' => "Paham nilai-nilai dalam pancasila",
            ],
            [
                'rubrik_id' => 3,
                'keterangan' => "Mengamalkan nilai-nilai pancasila dalam kehidupan sehari-hari",
            ],
            [
                'rubrik_id' => 3,
                'keterangan' => "Mengamalkan nilai-nilai pancasila dalam kehidupan sehari-hari",
            ],
            [
                'rubrik_id' => 3,
                'keterangan' => "Senantiasa mengembangkan nilai-nilai pancasila",
            ],

            [
                'rubrik_id' => 4,
                'keterangan' => "Bersedia mengorbankan waktu, tenaga, dan pikirannya untuk kemajuan bangsa dan negara",
            ],
            [
                'rubrik_id' => 4,
                'keterangan' => "Siap membela bangsa dan negara dari berbagai macam ancaman",
            ],
            [
                'rubrik_id' => 4,
                'keterangan' => "Berpartisipasi aktif dalam pembangunan masyarakat, bangsa dan negara",
            ],
            [
                'rubrik_id' => 4,
                'keterangan' => "Gemar membantu sesama warga negara yang mengalami kesulitan",
            ],
            [
                'rubrik_id' => 4,
                'keterangan' => "Yakin dan percaya bahwa pengorbanan untuk bangsa dan negaranya tidak sia-sia",
            ],


            [
                'rubrik_id' => 5,
                'keterangan' => "Memiliki kecerdasan emosional dan spiritual serta intelejensia",
            ],
            [
                'rubrik_id' => 5,
                'keterangan' => "Senantiasa memelihara jiwa dan raga",
            ],
            [
                'rubrik_id' => 5,
                'keterangan' => "Senantiasa bersyukur dan berdoa atas kenikmatan yang telah diberikan Tuhan Yang Maha Esa",
            ],
            [
                'rubrik_id' => 5,
                'keterangan' => "Gemar Berolahraga",
            ],
            [
                'rubrik_id' => 5,
                'keterangan' => "Senantiasa menjaga kesehatan",
            ],
            [
                'rubrik_id' => 5,
                'keterangan' => "Memiliki pengetahuan tentang Peraturan Baris Berbaris (PBB)",
            ],
        ]);
    }
}
