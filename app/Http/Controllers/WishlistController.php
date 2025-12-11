<?php

namespace App\Http\Controllers;

use App\Models\Wishlist;
use App\Models\Phone;
use Illuminate\Support\Facades\Auth;

class WishlistController extends Controller
{
    public function store(Phone $phone)
    {
        Wishlist::firstOrCreate([
            'user_id' => Auth::id(),
            'phone_id' => $phone->id,
        ]);

        return back()->with('success', 'Added to wishlist');
    }

    public function destroy(Phone $phone)
    {
        Wishlist::where('user_id', Auth::id())
                ->where('phone_id', $phone->id)
                ->delete();

        return back()->with('success', 'Removed from wishlist');
    }

public function index()
{
    $wishlists = Auth::user()
        ? Auth::user()->wishlist()->with('phone')->get()
        : collect(); // empty if not logged in

    return view('wishlist', compact('wishlists'));
}

}
