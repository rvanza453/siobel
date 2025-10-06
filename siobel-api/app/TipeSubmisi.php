<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class TipeSubmisi extends Model
{
    //
    protected $guarded = [];

    public function kegiatan()
    {
        return $this->hasMany(Kegiatan::class, 'tipe_submisi_id');
    }
}
