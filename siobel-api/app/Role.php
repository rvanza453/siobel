<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Role extends Model
{
    //
    protected $guarded = [];

    public function user()
    {
        return $this->hasMany(User::class, 'role_id');
    }

    public function due_date()
    {
        return $this->hasMany(DueDate::class, 'role_id');
    }
}
