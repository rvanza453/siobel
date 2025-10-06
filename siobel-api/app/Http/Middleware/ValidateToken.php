<?php

namespace App\Http\Middleware;

use App\GlobalFunction\GlobalFunction;
use App\User;
use Closure;


class ValidateToken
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
            if (!$data) {
                GlobalFunction::customException('Token False', 'Token', 401);
            } else {
                date_default_timezone_set('Asia/Jakarta');
                $date = date('Y-m-d h:i:s a', time());
                if ($date < $data->exp) {
                    $checkUser = User::where('token', $authorization)->first();
                    if ($checkUser != null) {
                        return $next($request);
                    } else {
                        GlobalFunction::customException('Terjadi kesalahan riwayat akses, harap login ulang', 'Token', 404);
                    }
                } else {
                    GlobalFunction::customException('Token Expired', 'Token', 401);
                }
            }
        } else {
            GlobalFunction::customException('Token Null', 'Token', 401);
        }
    }
}
