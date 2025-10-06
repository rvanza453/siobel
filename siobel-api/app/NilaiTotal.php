<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class NilaiTotal extends Model
{
    //
    protected $guarded = [];

    public function mahasiswa()
    {
        return $this->belongsTo(Mahasiswa::class, 'mahasiswa_id');
    }
}
