<?php

namespace App\Http\Middleware;

use App\GlobalFunction\GlobalFunction;
use App\User;
use Closure;

class ValidateMahasiswa
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @return mixed
     */
    public function handle($request, Closure $next)
    {
        if (!empty($request->header('authorization'))) {
            $authorization = $request->header('authorization');
            if (substr($authorization, 0, 7) == 'Bearer ') {
                $authorization = substr($authorization, 7);
            }
            $data = GlobalFunction::validateToken($authorization);
            if ($data == false) {
                GlobalFunction::customException('Token False', 'Token', 401);
            } else {
                if ($data->access == 3) {
                    $token = User::where('token', $authorization)->first();
                    if ($token != null) {
                        return $next($request);
                    } else {
                        GlobalFunction::customException('Harap Login ulang', 'Access', 401);
                    }
                } else {
                    GlobalFunction::customException('Akses Ditolak', 'Access', 403);
                }
            }
        } else {
            GlobalFunction::customException('Token Null', 'Token', 401);
        }
    }
}
