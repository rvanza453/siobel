<?php

namespace App\Http\Controllers;

use App\Exports\RekapAllExport;
use App\Exports\RekapExport;
use App\Jurusan;
use App\Kelas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Maatwebsite\Excel\Facades\Excel;

class RekapController extends Controller
{
    //
    public function preview($id) {
        $headers = DB::table('kelas')
                    ->join('dosen_kelas', 'kelas.id', '=', 'dosen_kelas.kelas_id')
                    ->join('dosens', 'dosen_kelas.dosen_id', '=', 'dosens.id')
                    ->join('jurusans', 'kelas.jurusan_id', '=', 'jurusans.id')
                    ->join('fakultas', 'jurusans.fakultas_id', '=', 'fakultas.id')
                    ->select('fakultas.nama as fakultas', 'jurusans.nama as jurusan', 'kelas.nama as kelas', 'dosens.nama as dosen')
                    ->where('kelas.id', $id)
                    ->get();

        $datas = DB::table('mahasiswas')
                    ->join('nilai_totals', 'nilai_totals.mahasiswa_id', '=', 'mahasiswas.id')
                    ->select('mahasiswas.nama as nama', 'mahasiswas.npm as npm', 'nilai_totals.nilai_total as nilai', 'nilai_totals.lulus as lulus')
                    ->where('mahasiswas.kelas_id', $id)
                    ->get();

        // print_r($headers);
        // dd($headers,$datas);
        return view('rekap_show', [
            'headers' => $headers,
            'datas' => $datas,
        ]); 
    }

    public function export($id) {
        $kelas = Kelas::where('id', $id)->first();
        $jurusan = Jurusan::where('id', $kelas['jurusan_id'])->first();
        return Excel::download(new RekapExport($id), 'REKAP_SIOBEL-'.$jurusan['nama'].'-'.$kelas['nama'].'.xlsx');
    }

    public function export_all() {
        return Excel::download(new RekapAllExport, 'Rekap_SIOBEL_KESELURUHAN.xlsx');
    }

    private static function export_disk($id) {
        $kelas = Kelas::where('id', $id)->first();
        $jurusan = Jurusan::where('id', $kelas['jurusan_id'])->first();
        return Excel::store(new RekapExport($id), 'REKAP_SIOBEL-'.$jurusan['nama'].'-'.$kelas['nama'].'.xlsx', 'rekap');
    }

    public function export_all_disk() {
        for($i=1; $i<=79; $i++){
            RekapController::export_disk($i);
        }
    }
}
