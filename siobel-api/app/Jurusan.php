<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Jurusan extends Model
{
    //
    protected $guarded = [];

    public function fakultas()
    {
        return $this->belongsTo(Fakultas::class, 'fakultas_id');
    }

    public function kelas()
    {
        return $this->hasMany(Kelas::class, 'jurusan_id');
    }
    public function dosen()
    {
        return $this->hasMany(Dosen::class, 'jurusan_id');
    }
    public function mahasiswa()
    {
        return $this->hasMany(Mahasiswa::class, 'jurusan_id');
    }
}
