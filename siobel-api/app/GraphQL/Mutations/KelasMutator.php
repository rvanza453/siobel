<?php

namespace App\GraphQL\Mutations;

use App\Mahasiswa;
use Illuminate\Support\Facades\DB;

class KelasMutator
{
    public function addDosen($root, array $args){
        $dosenKelas = DB::table('dosen_kelas')
                        ->insert([
                            'kelas_id' => $args['kelas_id'],
                            'dosen_id' => $args['dosen_id'],
                        ]);

        if($dosenKelas){
            return true;
        } else {
            return false;
        }
    }
    public function deleteDosen($root, array $args)
    {
        $dosenKelas = DB::table('dosen_kelas')
                        ->where([
                            'kelas_id' => $args['kelas_id'],
                            'dosen_id' => $args['dosen_id'],
                        ])
                        ->delete();

        if($dosenKelas){
            return true;
        } else {
            return false;
        }
    }

    public function addMahasiswa($root, array $args){
        $mahasiswaKelas = DB::table('mahasiswas')
                        ->where([
                            'id' => $args['id'],
                        ])
                        ->update([
                            'kelas_id' => $args['kelas_id'],
                        ]);

        if($mahasiswaKelas){
            return true;
        } else {
            return false;
        }
    }

    public function deleteMahasiswa($root, array $args){
        $mahasiswaKelas = DB::table('mahasiswas')
                        ->where([
                            'id' => $args['id'],
                            'kelas_id' => $args['kelas_id'],
                        ])
                        ->update([
                            'kelas_id' => NULL,
                        ]);

        if($mahasiswaKelas){
            return true;
        } else {
            return false;
        }
    }

    public function deleteAllMahasiswa($root, array $args){
        $kelas = $args['kelas_id'];

        $removeMahasiswa = DB::table('mahasiswas')
                            ->where(['kelas_id' => $kelas])
                            ->update(['kelas_id' => NULL]);
        if($removeMahasiswa){
            return true;
        } else {
            return false;
        }
    }

    public function randomMahasiswa($root, array $args){
        $jurusans = $args['jurusan'];
        $mahaJurusans = Mahasiswa::whereIn('jurusan_id', $jurusans)->whereNull('kelas_id')->get();

        return $mahaJurusans;
    }
}
