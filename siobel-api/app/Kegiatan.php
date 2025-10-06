<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Kegiatan extends Model
{
    //
    protected $guarded = [];

    public function indikator()
    {
        return $this->belongsTo(Indikator::class, 'indikator_id');
    }

    public function tipe_submisi()
    {
        return $this->belongsTo(TipeSubmisi::class, 'tipe_submisi_id');
    }

    public function nilai()
    {
        return $this->hasMany(Nilai::class, 'kegiatan_id');
    }

    public function submisi()
    {
        return $this->hasMany(Submisi::class, 'kegiatan_id');
    }
}
