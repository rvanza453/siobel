<?php

namespace App\GraphQL\Mutations;

use App\Mahasiswa;
use App\GlobalFunction\GlobalFunction;
use App\User;
use Illuminate\Support\Facades\DB;

class MahasiswaMutator
{
    public function create($root, array $args)
    {
        $existUser = DB::table('users')
                        ->where('email', $args['username'])
                        ->first();
        $existMahasiswa = DB::table('mahasiswas')
                        ->where('npm', $args['npm'])
                        ->first();
        if(is_null($existUser)){
            if(is_null($existMahasiswa)){
                // create user for mahasiswa
                $createUser = DB::table('users')
                                ->insertGetId([
                                    'email' => $args['username'],
                                    'password' => $args['password'],
                                ]);

                // create profile for mahasiswa
                $createMahasiswa = DB::table('mahasiswas')
                                ->insertGetId([
                                    'user_id' => $createUser,
                                    'jurusan_id' => $args['jurusan'],
                                    'nama' => $args['nama'],
                                    'npm' => $args['npm'],
                                ]);

                $mahasiswa = Mahasiswa::find($createMahasiswa);
            } else {
                GlobalFunction::customException('Mahasiswa sudah ada','User Validation');
            }
        } else {
            GlobalFunction::customException('User sudah ada','User Validation');
        }

        return $mahasiswa;
    }

    public function update($root, array $args){
        $req = [
            'id' => $args['mahasiswa_id'],
            'nama' => $args['nama'],
            'npm' => $args['npm'],
            'jurusan_id' => $args['jurusan'],
            'telp' => $args['phone'],
        ];

        $updateMahasiswa = Mahasiswa::find($req['id']);

        if(is_null($updateMahasiswa)){
            GlobalFunction::customException('Mahasiswa tidak ditemukan','User Validation');
        } else {
            // update profile for dosen
            $updateMahasiswa->jurusan_id = $req['jurusan_id'];
            $updateMahasiswa->nama = $req['nama'];
            $updateMahasiswa->npm = $req['npm'];
            $updateMahasiswa->telp = $req['telp'];
            $updateMahasiswa->save();
        }

        return $updateMahasiswa;
    }

    public function delete($root, array $args)
    {
        $getDosen = Mahasiswa::where('id', $args['mahasiswa_id'])->first();

        if(!is_null($getDosen)){
            $getUser = User::where('id', $getDosen['user_id'])->first();

            $getUser->delete();
            $getDosen->delete();
        } else {
            GlobalFunction::customException('Mahasiswa tidak ditemukan','User Validation');
        }

        return true;
    }
}
