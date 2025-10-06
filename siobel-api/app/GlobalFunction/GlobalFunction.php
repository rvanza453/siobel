<?php

namespace App\GlobalFunction;

use App\DueDate;
use App\Http\Controllers\Controller;
use App\Exceptions\CustomException;
use App\GlobalFunction\JWT;
use Carbon\Carbon;
use Illuminate\Support\Facades\Storage;

class GlobalFunction extends Controller
{

    public static function customException($message, $category, $code = 400)
    {
        throw new CustomException(
            $message,
            $category,
            $code
        );
    }

    public static function getHeaderToken()
    {
        foreach (getallheaders() as $name => $value) {
            if ($name == "authorization" || $name == "Authorization") {
                if (substr($value, 0, 7) == 'Bearer ') {
                    $value = substr($value, 7);
                }
                return $value;
            }
        }
        return null;
    }

    public static function validateToken($token)
    {
        try {
            $data = JWT::decode($token, env('JWT_SECRET'));
            return $data;
        } catch (\Throwable $th) {
            self::customException($th, 'invalid token', 401);
        }
    }

    public static function generateToken($data, $role)
    {
        date_default_timezone_set('Asia/Jakarta');
        $date = date('Y-m-d h:i:s a', time() + env('CUSTOM_JWT_EXP_DAYS') * 3600 * 24);
        $data['exp'] = $date;
        $data['access'] = $role;
        return JWT::encode($data, env('JWT_SECRET'));
    }


    public static function deleteFile($file_path)
    {
        $file_path = str_replace(env('FILE_URL'), '', $file_path);
        Storage::delete('public/' . $file_path);
        return true;
    }

    public static function base64_image_check($base64, $name = null)
    {
        $file_extension_allowed = [
            'base64_type' => [
                'image/jpeg',
                'image/jpg',
                'image/png',
            ],
            'extension_type' => [
                'png',
                'jpeg',
                'jpg',
            ],
        ];
        $file_max_size = 1024*1024;


        $file_extension = GlobalFunction::base64_validator($base64, $file_extension_allowed, $file_max_size);
        date_default_timezone_set('Asia/Jakarta');
        $file_name = date("Y") . '_' . date("m") . '_' . date('d') . '_' . date('his') . '-' . $name;
        if ($file_extension != NULL) {
            return GlobalFunction::save_file('images', $base64, $file_extension, $file_name);
        } else {
            return NULL;
        }
    }

    public static function base64_document_check($base64, $name = null)
    {
        $file_extension_allowed = [
            'base64_type' => [
                'application/pdf',
            ],
            'extension_type' => [
                'pdf'
            ],
        ];
        $file_max_size = 1024*500;

        $file_extension = GlobalFunction::base64_validator($base64, $file_extension_allowed, $file_max_size);
        if ($file_extension != NULL) {
            return GlobalFunction::save_file('document', $base64, $file_extension, $name);
        } else {
            return NULL;
        }
    }

    public static function base64_video_check($base64, $name = null)
    {
        $file_extension_allowed = [
            'base64_type' => [
                'video/mp4',
            ],
            'extension_type' => [
                'mp4',
            ],
        ];
        $file_max_size = 1024*1024*10;


        $file_extension = GlobalFunction::base64_validator($base64, $file_extension_allowed, $file_max_size);
        date_default_timezone_set('Asia/Jakarta');
        $file_name = date("Y") . '_' . date("m") . '_' . date('d') . '_' . date('his') . '-' . $name;
        if ($file_extension != NULL) {
            return GlobalFunction::save_file('videos', $base64, $file_extension, $file_name);
        } else {
            return NULL;
        }
    }

    public static function getDueDate($role){
        $dateNow = Carbon::now()->toDateString();
        $date = DueDate::where('role_id', $role)->where('due_date', '>', $dateNow)->first();
        if($date == NULL){
            return true;
        } else {
            return false;
        }

    }

    /*
  |--------------------------------------------------------------------------
  | Private function
  |--------------------------------------------------------------------------
  */
    private static function base64_validator($base64, $file_extension_allowed, $file_max_size)
    {
        // Validate base64
        if (base64_encode(base64_decode($base64, true)) === $base64)
            return NULL;

        // file extension validator
        $file_extension_valid = false;
        for ($i = 0; $i < count($file_extension_allowed['base64_type']); $i++) {
            if (!strpos($base64, $file_extension_allowed['base64_type'][$i]) === false) {
                // Jika valid
                $file_extension_valid = true;
                $extension = $file_extension_allowed['extension_type'][$i];
            }
        }
        if (!$file_extension_valid)
            return NULL;

        // file size validator
        $file_size = strlen(base64_decode($base64)) / 1024; // kb size
        if ($file_size > $file_max_size)
            return NULL;

        return $extension;
    }

    private static function save_file($folder_name, $file_base64, $file_extension, $name)
    {
        date_default_timezone_set('Asia/Jakarta');
        if ($name != null) {
            $file_name =  $name . '.' . $file_extension;
        } else {
            $file_name = date("Y") . '_' . date("m") . '_' . date('d') . '_' . date('his') . '.' . $file_extension;
        }
        $arrData = explode(";base64,", $file_base64);
        $imageData = base64_decode($arrData[count($arrData) - 1]);
        // Save file
        $file_base = 'public';
        $file_path = $folder_name . '/' . $file_name;
        $res = Storage::disk($file_base)->put($file_path, $imageData);
        return env('FILE_URL') . $file_path;
    }
}
