<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Blog extends Model
{
    /** @use HasFactory<\Database\Factories\BlogFactory> */
    use HasFactory;
    protected $fillable = [ 'title','slug','content','category_id','brand_id','thumbnail',];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

        public function brand() {
        return $this->belongsTo(Brand::class);
    }

    public function comments()
{
    return $this->hasMany(Comment::class);
}
}
