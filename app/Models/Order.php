<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Order extends Model
{
      use HasFactory;
     protected $fillable = [
        'user_id',
        'phone_id',
        'quantity',
        'status',
        'total_price',
        'shipping_address',
        'receipt'
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function phone()
    {
        return $this->belongsTo(Phone::class);
    }
}
