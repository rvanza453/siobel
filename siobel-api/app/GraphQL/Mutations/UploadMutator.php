<?php

namespace App\GraphQL\Mutations;

use App\GlobalFunction\GlobalFunction;
use App\Mahasiswa;
use App\NilaiTotal;
use App\Submisi;
use Illuminate\Support\Facades\Storage;
use \Smalot\PdfParser\Parser;

class UploadMutator
{
    public function create($root, array $args) {
        // ambil user id dari token
        $tokenParse = GlobalFunction::validateToken(GlobalFunction::getHeaderToken());
        $id = $tokenParse->id;
        $dueDate = GlobalFunction::getDueDate($tokenParse->access);
        $username = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->email;
        $mahasiswaID = Mahasiswa::where('user_id', $id)->first();
        $tipe = $args['tipe_submisi_id'];

        $duplicate = Submisi::where('mahasiswa_id', $mahasiswaID['id'])->where('kegiatan_id', $args['kegiatan_id'])->first();
        if(!is_null($duplicate)){
            GlobalFunction::customException('Tugas sudah ada, reload halaman jika tidak muncul', 'Submisi Validate');
        }

        $nTotal = NilaiTotal::where('mahasiswa_id', $mahasiswaID)->first();

        if($dueDate == false){
            if(!is_null($args['path']) || !is_null($args['link'])){
                if(is_null($nTotal)){
                    if(is_null($args['path'])){
                        $f_path = NULL;
                    } else {
                        // check which extention type 
                        if($tipe == 1){
                            $f_path = GlobalFunction::base64_document_check($args['path'], $username .'-' . $args['kegiatan_id'] .'-'. $mahasiswaID['id'] . '-doc');
                            self::uploadConvert($username, $args['kegiatan_id'], $mahasiswaID['id']);
                        } else if($tipe == 2){
                            $f_path = GlobalFunction::base64_image_check($args['path'], $username .'-' . $args['kegiatan_id'] .'-'. $mahasiswaID['id'] . '-img');
                        } else if($tipe == 3){
                            $f_path = GlobalFunction::base64_video_check($args['path'], $username .'-' . $args['kegiatan_id'] .'-'. $mahasiswaID['id'] . '-vid');
                        }
        
                        // if still null means nothing match
                        if($f_path == NULL){
                            GlobalFunction::customException('Format file tidak cocok atau ukuran terlalu besar', 'File validate');
                        }
                    }
                } else {
                    GlobalFunction::customException('Tidak bisa melakukan upload, nilai anda sudah terkunci', 'Upload validate');
                }
            } else {
                GlobalFunction::customException('Upload harus terisi', 'File validate');
            }
        } else {
            GlobalFunction::customException('Batas waktu sudah berakhir, tidak bisa melakukan perubahan', 'Date validation');
        }

        $createSubmisi = new Submisi();
        $createSubmisi->mahasiswa_id = $mahasiswaID['id'];
        $createSubmisi->kegiatan_id = $args['kegiatan_id'];
        $createSubmisi->path = $f_path;
        $createSubmisi->link = $args['link'];
        $createSubmisi->save();

        return $createSubmisi;
    }

    public function update($root, array $args) {
        // ambil user_id dari token
        $tokenParse = GlobalFunction::validateToken(GlobalFunction::getHeaderToken());
        $id = $tokenParse->id;
        $dueDate = GlobalFunction::getDueDate($tokenParse->access);
        $username = GlobalFunction::validateToken(GlobalFunction::getHeaderToken())->email;
        $mahasiswa = Mahasiswa::where('user_id', $id)->first();
        $tipe = $args['tipe_submisi_id'];
        
        $submisi = Submisi::where('id', $args['id'])->where('mahasiswa_id', $mahasiswa['id'])->first();
        
        if(is_null($submisi)){
            GlobalFunction::customException('Terjadi kesalahan update silahkan coba lagi atau login ulang', 'Access Validate');
        } else {
            if($dueDate == false){
                if(!is_null($args['path']) || !is_null($args['link'])){
                    // jika belum dinilai maka true
                    if($submisi['nilai'] == 0){
                        if(is_null($args['path'])){
                            $f_path = NULL;
                        } else {
                            // check which extention type 
                            if($tipe == 1){
                                $f_path = GlobalFunction::base64_document_check($args['path'], $username .'-' . $args['kegiatan_id'] .'-'. $mahasiswa['id'] . '-doc');
                                self::uploadConvert($username, $args['kegiatan_id'], $mahasiswa['id']);
                            } else if($tipe == 2){
                                $f_path = GlobalFunction::base64_image_check($args['path'], $username .'-' . $args['kegiatan_id'] .'-'. $mahasiswa['id'] . '-img');
                            } else if($tipe == 3){
                                $f_path = GlobalFunction::base64_video_check($args['path'], $username .'-' . $args['kegiatan_id'] .'-'. $mahasiswa['id'] . '-vid');
                            }
            
                            // if still null means nothing match
                            if($f_path == NULL){
                                GlobalFunction::customException('Format file tidak cocok atau ukuran terlalu besar', 'File validate');
                            }
                        }
                    } else {
                        GlobalFunction::customException('Tidak bisa melakukan perubahan, tugas sudah dinilai', 'Upload validate');
                    }
                } else {
                    GlobalFunction::customException('Upload harus terisi', 'File validate');
                }
            } else {
                GlobalFunction::customException('Batas waktu sudah berakhir, tidak bisa melakukan perubahan', 'Date validation');
            }

    
            $submisi->path = $f_path;
            $submisi->link = $args['link'];
            $submisi->save();
        }
        
        return $submisi;
    }

    public function delete($root, array $args) {
        // ambil user_id dari token
        $tokenParse = GlobalFunction::validateToken(GlobalFunction::getHeaderToken());
        $id = $tokenParse->id;
        $dueDate = GlobalFunction::getDueDate($tokenParse->access);
        $mahasiswa = Mahasiswa::where('user_id', $id)->first();

        $submisi = Submisi::where('id', $args['id'])->where('mahasiswa_id', $mahasiswa['id'])->first();
        if(is_null($submisi)){
            GlobalFunction::customException('Terjadi kesalahan riwayat akses, silahkan login ulang', 'Access Validate');
        } else {
            if($dueDate == false){
                // jika belum dinilai maka true
                if($submisi['nilai'] == 0){
                    GlobalFunction::deleteFile($submisi['path']);
                    $submisi->delete();
                } else {
                    GlobalFunction::customException('Tidak bisa dihapus, tugas sudah dinilai', 'Upload validate');
                }
            } else {
                GlobalFunction::customException('Batas waktu sudah berakhir, tidak bisa melakukan perubahan', 'Date validation');
            }
        }

        return true;
    }

    public function getText($root, array $args) {
        $arrayPath = $args['path'];
        $arrayFilename = [];
        foreach($arrayPath as $path){
            $filename = str_replace(env('FILE_URL')."document/", "", $path);
            $filename = str_replace("pdf", "txt", $filename);
            array_push($arrayFilename, $filename);
        }

        // $filename = $username."-".$kegiatan."-".$mahasiswaID."-doc.txt";

        $arrayContent = [];
        foreach($arrayFilename as $filename){
            $fn = fopen(env('FILE_URL')."txt/".$filename,"r");
            $content = "";
            while(! feof($fn))  {
              $content .= " ".fgets($fn);
              $content = trim($content);
            }
            fclose($fn);
            array_push($arrayContent, $content);
        }

        return $arrayContent;
    }

    public function txtConvert($root, array $args) {
        $username = strval($args['npm']);
        $kegiatan = strval($args['kegiatan']);
        $mahasiswaID = strval($args['mahasiswa_id']);

        $filename = $username."-".$kegiatan."-".$mahasiswaID."-doc";

        $parser = new Parser();
        $pdf    = $parser->parseFile(env('FILE_URL').'document/'.$filename.'.pdf');
        
        $text = $pdf->getText();

        Storage::disk('public')->put('txt/'.$filename.'.txt', $text);
        return true;
    }

    public static function uploadConvert($username, $kegiatan, $mahasiswaID) {
        $filename = $username."-".$kegiatan."-".$mahasiswaID."-doc";

        $parser = new Parser();
        $pdf    = $parser->parseFile(env('FILE_URL').'document/'.$filename.'.pdf');
        
        $text = $pdf->getText();

        Storage::disk('public')->put('txt/'.$filename.'.txt', $text);
    }
}