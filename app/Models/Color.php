<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Color extends Model
{
    public function phones()
{
    return $this->belongsToMany(Phone::class, 'color_phone', 'color_id', 'phone_id');
}

}
