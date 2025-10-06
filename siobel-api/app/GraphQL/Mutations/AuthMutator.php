<?php

namespace App\GraphQL\Mutations;

use App\User;
use Illuminate\Support\Arr;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Auth;
use App\GlobalFunction\GlobalFunction;
use Illuminate\Support\Facades\Mail;

class AuthMutator
{

    public function login($root, array $args) {

        $creds = Arr::only($args, ['email', 'password']);
        $data = null;

        $user = User::where('email', $args['email'])->first();
        if(!is_null($user)){
            if(Auth::attempt($creds)){
                $data = ([
                    'id' => $user['id'],
                    'email' => $user['email'],
                ]);
                
                // if token NULL make new token, else get token
                if(is_null($user->token)){
                    $user->token = GlobalFunction::generateToken($data, $user['role_id']);;
                    $user->save();
                } else {
                    $getToken =  GlobalFunction::validateToken($user['token']);
                    date_default_timezone_set('Asia/Jakarta');
                    $date = date('Y-m-d h:i:s a', time());
    
                    // if exired make new token
                    if ($date > $getToken->exp) {
                        $user->token = GlobalFunction::generateToken($data, $user['role_id']);;
                        $user->save();
                    }
                }
    
                return [
                    'user' => $user,
                    'token' => $user->token
                ];
    
            }else {
                GlobalFunction::customException('Password salah', 'Auth');
            }
        } else {
            GlobalFunction::customException('Username tidak terdaftar', 'Auth');
        }

    }

    public function resetPassword($root, array $args){
        $data = [
            'from' => $args['username'],
            'pesan' => $args['pesan']
        ];
        
        Mail::send('mail', $data, function($message) {
            $message->to(env('MAIL_TO'), 'Admin SIOBEL')->subject('Reset Password SIOBEL');
        });

        if (Mail::failures()) {
            GlobalFunction::customException('Gagal mengirim request reset password', 'Mail');
        }
        
        return true;
    }

}
