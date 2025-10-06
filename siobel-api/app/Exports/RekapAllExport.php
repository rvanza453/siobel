<?php

namespace App\Exports;

use Illuminate\Contracts\View\View;
use Illuminate\Support\Facades\DB;
use Maatwebsite\Excel\Concerns\FromView;
use Maatwebsite\Excel\Concerns\ShouldAutoSize;
use Maatwebsite\Excel\Concerns\WithMultipleSheets;

class RekapAllExport implements WithMultipleSheets
{
    public function sheets(): array
    {
        $sheets = [];

        for ($kelas = 1; $kelas <= 79; $kelas++) {
            $sheets[] = new RekapExport($kelas);
        }
        return $sheets;
    }
}
