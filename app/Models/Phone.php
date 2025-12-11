<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\Category;
use App\Models\Color;
use App\Models\Storage;

class Phone extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'slug',
        'thumbnail',
        'category_id',
        'brand_id',
        'description',
        'price',
        'stock',
        'model',
        'display',
        'resolution',
        'os',
        'chipset',
        'main_camera',
        'selfie_camera',
        'features',
        'battery',
        'charging',
        'charging_port',
        'weight',
        'dimensions',
    ];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function colors()
    {
        return $this->belongsToMany(Color::class, 'color_phone', 'phone_id', 'color_id');
    }

    public function storages()
    {
        return $this->belongsToMany(Storage::class, 'phone_storage', 'phone_id', 'storage_id');
    }

    public function orders()
    {
    return $this->hasMany(Order::class);
    }

        public function brand()
    {
        return $this->belongsTo(Brand::class);
    }

    public function wishlistedBy()
    {
        return $this->hasMany(Wishlist::class);
    }

    public function isWishlistedBy($userId)
{
    return $this->wishlistedBy()->where('user_id', $userId)->exists();
}

public function cartedBy()
{
    return $this->hasMany(Cart::class);
}

}

