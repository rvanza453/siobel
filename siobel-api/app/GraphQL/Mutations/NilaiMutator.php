<?php

namespace App\GraphQL\Mutations;

use App\Dosen;
use App\GlobalFunction\GlobalFunction;
use App\Submisi;
use App\DosenKelas;
use App\Kegiatan;
use App\Kelas;
use App\Mahasiswa;
use App\NilaiPlagiasi;
use App\NilaiTotal;
use App\User;
use Illuminate\Support\Facades\Hash;

class NilaiMutator
{
    public function updateNilai($root, array $args) {

        // check dosen apakah ada pada kelas tersebut (dari token)
        $tokenParse = GlobalFunction::validateToken(GlobalFunction::getHeaderToken());
        $userID = $tokenParse->id;
        $dueDate = GlobalFunction::getDueDate($tokenParse->access);
        $dosenID = Dosen::where('user_id', $userID)->first();
        $checkKelas = DosenKelas::where('dosen_id', $dosenID['id'])->where('kelas_id', $args['kelas_id'])->first();

        $submisi = Submisi::where('id', $args['submisi_id'])->first();
        $nTotal = NilaiTotal::where('mahasiswa_id', $submisi['mahasiswa_id'])->first();

        if($dueDate == false){
            if(!is_null($checkKelas)) {
                $getSubmisi = Submisi::find($args['submisi_id']);
                if(!is_null($getSubmisi)){
                    if(is_null($nTotal)){
                        $getSubmisi->nilai = $args['nilai'];
                        $getSubmisi->save();
                    } else {
                        GlobalFunction::customException('Nilai sudah terkunci, tidak bisa melakukan penilaian lagi', 'Submisi validation');
                    }
                } else {
                    GlobalFunction::customException('Tidak ada data submisi atau submisi tidak', 'Submisi validation');
                }
            } else {
                GlobalFunction::customException('Dosen kelas tidak valid atau tidak ada pada kelas ini', 'Dosen validation');
            }
        } else {
            GlobalFunction::customException('Batas waktu penilaian sudah berakhir, tidak bisa melakukan perubahan lagi', 'Date validation');
        }

        return true;
    }

    public function kunciNilai($root, array $args){
        $total = 0;
        $userID = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->id;
        $dosenID = Dosen::where('user_id', $userID)->first();
        $checkKelas = DosenKelas::where('dosen_id', $dosenID['id'])->where('kelas_id', $args['kelas_id'])->first();
        
        $kegiatanWajibID = Kegiatan::where('sifat', 1)->pluck('id')->toArray();
        $submisiWajibID = Submisi::where('mahasiswa_id', $args['mahasiswa_id'])->pluck('kegiatan_id')->toArray();
        $checkWajib = array_diff($kegiatanWajibID, $submisiWajibID);

        $duplicate = NilaiTotal::where('mahasiswa_id', $args['mahasiswa_id'])->first();
        if(!is_null($duplicate)){
            GlobalFunction::customException('Duplikasi nilai akhir', 'Nilai Validation');
        }

        $checkNilai = Submisi::where('mahasiswa_id', $args['mahasiswa_id'])->whereIn('kegiatan_id', $kegiatanWajibID)->pluck('nilai')->toArray();

        
        if(!is_null($checkKelas)) {
            // jika semua id kegiatan wajib ada di submisi maka true
            if(count($checkWajib) == 0){

                // loop submisi mahasiswa, jika ada nilai 0 pada submisi wajib maka dicekal
                foreach($checkNilai as $nilai){
                    if($nilai == 0){
                        GlobalFunction::customException('Ada kegiatan wajib yang belum dinilai', 'Submisi Validation');
                    }
                }

                $getAllSubmisi = Submisi::where('mahasiswa_id', $args['mahasiswa_id'])->get();
                // hitung total poin
                foreach($getAllSubmisi as $nilais){
                    if(isset($nilais->nilai)){
                        $total +=  $nilais->nilai;
                    }
                }
                // jika poin > 100 maka kembalikan ke 100
                if($total >= 100){
                    $total = 100;
                }
                ($total>=62) ? $lulus='LULUS' : $lulus='TIDAK LULUS';
                foreach($getAllSubmisi as $submisi){
                    // kunci status jadi 1 
                    if(isset($submisi->status)){
                        $submisi->status = 1;
                        $submisi->save();
                    }
                }
                $nilaiTotal = new NilaiTotal;
                $nilaiTotal->mahasiswa_id = $args['mahasiswa_id'];
                $nilaiTotal->dosen_id = $args['dosen_id'];
                $nilaiTotal->nilai_total = $total;
                $nilaiTotal->lulus = $lulus;
                $nilaiTotal->save();
            } else {
                GlobalFunction::customException('Kegiatan wajib mahasiswa belum lengkap, tidak bisa dikunci', 'Submisi Validation');
            }
        } else {
            GlobalFunction::customException('Dosen kelas tidak valid atau tidak ada pada kelas ini', 'Dosen validation');
        }

        return $nilaiTotal;
    }

    public function kunciKelasAutoscore($root, array $args) {
        $getMahasiswas = Mahasiswa::where('kelas_id', $args['kelas_id'])->get();
        $getKegiatan = Kegiatan::all();
        $total = 0;

        foreach($getMahasiswas as $mahasiswa){
            $checkNilai = NilaiTotal::where('mahasiswa_id', $mahasiswa->id)->first();
            
            if(is_null($checkNilai)){
                $getSubmisi = Submisi::where('mahasiswa_id', $mahasiswa->id)->get();
                foreach($getSubmisi as $submisi) {
                    foreach ($getKegiatan as $kegiatan){
                        if($kegiatan['id'] == $submisi->kegiatan_id){
                            if($submisi->nilai == 0){
                                $currentSubmisi = Submisi::where('mahasiswa_id', $mahasiswa->id)->where('kegiatan_id', $kegiatan['id'])->first();
                                $currentSubmisi->nilai = $kegiatan['max_poin'];
                                $currentSubmisi->save();
                            }
                        }
                    }
                }
    
                $getAllSubmisi = Submisi::where('mahasiswa_id', $mahasiswa->id)->get();
                // hitung total poin
                foreach($getAllSubmisi as $nilais){
                    if(isset($nilais->nilai)){
                        $total +=  $nilais->nilai;
                    }
                }
                // jika poin > 100 maka kembalikan ke 100
                if($total >= 100){
                    $total = 100;
                }
                ($total>=62) ? $lulus='LULUS' : $lulus='TIDAK LULUS';
                foreach($getAllSubmisi as $sub){
                    // kunci status jadi 1 
                    if(isset($sub->status)){
                        $sub->status = 1;
                        $sub->save();
                    }
                }
                $nilaiTotal = new NilaiTotal;
                $nilaiTotal->mahasiswa_id = $mahasiswa->id;
                $nilaiTotal->dosen_id = $args['dosen_id'];
                $nilaiTotal->nilai_total = $total;
                $nilaiTotal->lulus = $lulus;
                $nilaiTotal->save();

            }

        }

        return true;
    }

    public function kunciKelas($root, array $args) {
        $getMahasiswas = Mahasiswa::where('kelas_id', $args['kelas_id'])->get();
        $getKegiatan = Kegiatan::all();
        $total = 0;

        foreach($getMahasiswas as $mahasiswa){
            $checkNilai = NilaiTotal::where('mahasiswa_id', $mahasiswa->id)->first();
            
            if(is_null($checkNilai)){
                $getSubmisi = Submisi::where('mahasiswa_id', $mahasiswa->id)->get();
                $wajib = 1;
                foreach($getSubmisi as $submisi) {
                    foreach ($getKegiatan as $kegiatan){
                        if($kegiatan['id'] == $submisi->kegiatan_id){
                            if($submisi->nilai == 0){
                                // ada kegiatan wajib yang belum dinilai
                                $wajib = 0;
                            }
                        }
                    }
                }

                if($wajib == 1){
                    $getAllSubmisi = Submisi::where('mahasiswa_id', $mahasiswa->id)->get();
                    // hitung total poin
                    foreach($getAllSubmisi as $nilais){
                        if(isset($nilais->nilai)){
                            $total +=  $nilais->nilai;
                        }
                    }
                    // jika poin > 100 maka kembalikan ke 100
                    if($total >= 100){
                        $total = 100;
                    }
                    ($total>=62) ? $lulus='LULUS' : $lulus='TIDAK LULUS';
                    foreach($getAllSubmisi as $sub){
                        // kunci status jadi 1 
                        if(isset($sub->status)){
                            $sub->status = 1;
                            $sub->save();
                        }
                    }
                    $nilaiTotal = new NilaiTotal;
                    $nilaiTotal->mahasiswa_id = $mahasiswa->id;
                    $nilaiTotal->dosen_id = $args['dosen_id'];
                    $nilaiTotal->nilai_total = $total;
                    $nilaiTotal->lulus = $lulus;
                    $nilaiTotal->save();
                }
            }

        }

        return true;
    }

    public function kunciKeseluruhan($root, array $args){
        $admin = User::where('role_id', 1)->first();

        if (Hash::check($args['keyword'], $admin->password)){
            $kelasID = Kelas::where('nama', 'not like', 'Dummy%')->pluck('id')->toArray();
    
            foreach($kelasID as $kelas){
                $this->kunciKelas('all', ['kelas_id' => $kelas, 'dosen_id' => 0]);
            }
        } else {
            GlobalFunction::customException('Keyword Salah', 'Keyword');
        }
        return true;
    }
}