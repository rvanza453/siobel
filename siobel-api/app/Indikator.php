<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Indikator extends Model
{
    //
    protected $guarded = [];

    public function rubrik()
    {
        return $this->belongsTo(Rubrik::class, 'rubrik_id');
    }

    public function kegiatan()
    {
        return $this->hasMany(Kegiatan::class, 'indikator_id');
    }
}
