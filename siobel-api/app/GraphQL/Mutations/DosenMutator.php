<?php

namespace App\GraphQL\Mutations;

use App\Dosen;
use App\GlobalFunction\GlobalFunction;
use App\User;
use Illuminate\Support\Facades\DB;

class DosenMutator
{
    public function create($root, array $args)
    {
        $existUser = DB::table('users')
                        ->where('email', $args['username'])
                        ->first();
        $existDosen = DB::table('dosens')
                        ->where('nidn', $args['nidn'])
                        ->first();
        if(is_null($existUser)){
            if(is_null($existDosen)){
                // create user for dosen
                $createUser = DB::table('users')
                                ->insertGetId([
                                    'email' => $args['username'],
                                    'password' => $args['password'],
                                    'role_id' => 2
                                ]);

                // create profile for dosen
                $createDosen = DB::table('dosens')
                                ->insertGetId([
                                    'user_id' => $createUser,
                                    'nama' => $args['nama'],
                                    'nidn' => $args['nidn'],
                                ]);
                
                $dosen = Dosen::find($createDosen);
            } else {
                GlobalFunction::customException('Dosen sudah ada','User Validation');
            }
        } else {
            GlobalFunction::customException('User sudah ada','User Validation');
        }

        return $dosen;
    }

    public function update($root, array $args){
        $req = [
            'id' => $args['dosen_id'],
            'nama' => $args['nama'],
            'nidn' => $args['nidn'],
        ];

        $updateDosen = Dosen::find($req['id']);

        if(is_null($updateDosen)){
            GlobalFunction::customException('Dosen tidak ditemukan','User Validation');
        } else {
            // update profile for dosen
            $updateDosen->nama = $req['nama'];
            $updateDosen->nidn = $req['nidn'];
            $updateDosen->save();
        }

        return $updateDosen;
    }

    public function delete($root, array $args)
    {
        $getDosen = Dosen::where('id', $args['dosen_id'])->first();

        if(!is_null($getDosen)){
            $getUser = User::where('id', $getDosen['user_id'])->first();

            $getUser->delete();
            $getDosen->delete();
        } else {
            GlobalFunction::customException('Dosen tidak ditemukan','User Validation');
        }

        return true;
    }
}
