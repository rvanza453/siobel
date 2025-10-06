<?php

namespace App\GraphQL\Queries;

use Illuminate\Support\Facades\Auth;

use App\GlobalFunction\GlobalFunction;
use App\User;
use App\Mahasiswa;
use App\Dosen;
use App\DosenKelas;
use App\NilaiTotal;
use App\Submisi;

class UserQuery
{
    /**
     * @param  null  $_
     * @param  array<string, mixed>  $args
     */
    public function __invoke($_, array $args)
    {
        // TODO implement the resolver
        
    }

    public function me() {
        $userID = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->id;
        $user = User::where('id', $userID)->first();

        return $user;
    }


    // private function _self_mahasiswa($id){
    //     $mahasiswa = Mahasiswa::where('user_id', $id)->first();
    //     $nilaiTotal = NilaiTotal::where('mahasiswa_id', $mahasiswa['id'])->first();
    //     $submisi = Submisi::where('mahasiswa_id', $mahasiswa['id'])->first();

    //     return [
    //         'mahasiswa' => $mahasiswa,
    //         // 'jurusan' => $jurusan,
    //         'submisi' => $submisi,
    //         'nilai_total' => $nilaiTotal,
    //         // 'dosen' => $selfDosen
    //     ];
    // }

    // private function _self_dosen($id){
    //     $dosen = Dosen::where('user_id', $id)->first();
    //     $kelas = DosenKelas::where('dosen_id', $dosen['id'])->get();

    //     return [
    //         'dosen' => $dosen,
    //         'kelas' => $kelas,
    //         // 'jurusan' => $jurusan,
    //         // 'dosen' => $selfMahasiswa
    //     ];
    // }
}
