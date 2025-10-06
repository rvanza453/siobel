<?php

namespace App\Exports;

use Illuminate\Contracts\View\View;
use Illuminate\Support\Facades\DB;
use Maatwebsite\Excel\Concerns\FromView;
use Maatwebsite\Excel\Concerns\ShouldAutoSize;
use Maatwebsite\Excel\Concerns\WithTitle;

class RekapExport implements FromView, ShouldAutoSize, WithTitle
{
    protected $id;

    function __construct($id)
    {
        $this->id = $id;
    }

    public function view(): View
    {
        $headers = DB::table('kelas')
                    ->join('dosen_kelas', 'kelas.id', '=', 'dosen_kelas.kelas_id')
                    ->join('dosens', 'dosen_kelas.dosen_id', '=', 'dosens.id')
                    ->join('jurusans', 'kelas.jurusan_id', '=', 'jurusans.id')
                    ->join('fakultas', 'jurusans.fakultas_id', '=', 'fakultas.id')
                    ->select('fakultas.nama as fakultas', 'jurusans.nama as jurusan', 'kelas.nama as kelas', 'dosens.nama as dosen')
                    ->where('kelas.id', $this->id)
                    ->get();

        $datas = DB::table('mahasiswas')
                    ->join('nilai_totals', 'nilai_totals.mahasiswa_id', '=', 'mahasiswas.id')
                    ->select('mahasiswas.nama as nama', 'mahasiswas.npm as npm', 'nilai_totals.nilai_total as nilai', 'nilai_totals.lulus as lulus')
                    ->where('mahasiswas.kelas_id', $this->id)
                    ->get();

        return view('rekap', [
            'headers' => $headers,
            'datas' => $datas,
        ]); 
    }

    public function title(): string
    {
        $getKelas = DB::table('kelas')
                    ->join('jurusans', 'kelas.jurusan_id', '=', 'jurusans.id')
                    ->select('jurusans.nama as jurusan', 'kelas.nama as kelas')
                    ->where('kelas.id', $this->id)
                    ->get();
        $title = $getKelas[0]->jurusan.'-'.$getKelas[0]->kelas;
        return $title;
    }
}