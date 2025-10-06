<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Rubrik extends Model
{
    //
    protected $guarded = [];

    public function indikator()
    {
        return $this->hasMany(Indikator::class, 'rubrik_id');
    }
}
