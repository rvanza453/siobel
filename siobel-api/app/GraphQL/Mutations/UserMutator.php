<?php

namespace App\GraphQL\Mutations;

use App\Dosen;
use App\GlobalFunction\GlobalFunction;
use App\Mahasiswa;
use App\User;
use Illuminate\Support\Facades\Hash;

class UserMutator
{
    /**
     * @param  null  $_
     * @param  array<string, mixed>  $args
     */
    public function updateUserPassword($root, array $args){
        $id = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->id;

        $userUpdate = User::find($id);
        if(Hash::check($args['password_old'], $userUpdate['password'])){
            $userUpdate->password = $args['password_new'];
            $userUpdate->save();
        } else {
            GlobalFunction::customException("Password Lama Salah", 'Password Validate');
        }

        return true;
    }

    public function updateUser($root, array $args){
        $id = $args['id'];
        $email = $args['email'];
        $password = $args['password'];
        $nama = $args['nama'];
        $no_induk = $args['no_induk'];

        $userUpdate = User::find($id);
        if($userUpdate == NULL){
            GlobalFunction::customException("User salah atau tidak ditemukan ", 'Validate');
        } else {
            $roleUser = $userUpdate->role_id;
            if($roleUser == 2){
                $userDosen = Dosen::where('user_id', $userUpdate->id)->first();

                $userDosen->nama = $nama;
                $userDosen->nidn = $no_induk;
            } elseif($roleUser == 3) {
                $userMahasiswa = Mahasiswa::where('user_id', $userUpdate->id)->first();

                $userMahasiswa->nama = $nama;
                $userMahasiswa->npm = $no_induk;
                $userMahasiswa->kelas_id = $args['kelas_id'];
                $userMahasiswa->jurusan_id = $args['jurusan_id'];
            }
            $userUpdate->password = Hash::make($password);
            $userUpdate->email = $email;
            $userUpdate->save();
        }
        
        return true;
    }

    // public function updateProfileDosen($root, array $args){
    //     $id = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->id;
    //     $role = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->access;

    //     $userUpdate = User::find($id);
    //     $profileUpdate = 
    // }

    // public function updateProfileMahasiswa($root, array $args){
    //     $id = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->id;
    //     $role = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->access;
        
    // }
}
