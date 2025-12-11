<?php

namespace App\Http\Controllers;

use App\Models\Cart;
use App\Models\Phone;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class CartController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {

        $cartItems = Cart::where('user_id', Auth::id())->with('phone')->get();
        return view('cart.index', compact('cartItems'));
    }

    /**
     * Store a newly created resource in storage.
     */
public function store(Phone $phone)
{
    $user = auth()->user();

    // Add to cart or increase quantity
    $cart = Cart::firstOrCreate(
        ['user_id' => $user->id, 'phone_id' => $phone->id],
        ['quantity' => 1]
    );

    return back();
}

public function destroy(Phone $phone)
{
    $user = auth()->user();
    $user->cart()->where('phone_id', $phone->id)->delete();

    return back()->with('success', 'Item removed from cart.');
}



    /**
     * Update the specified resource in storage.
     */
public function update(Request $request, $phoneId)
{
    $request->validate([
        'quantity' => 'required|integer|min:1'
    ]);

    $cartItem = Cart::where('user_id', auth()->id())
                    ->where('phone_id', $phoneId)
                    ->firstOrFail();

    $phone = $cartItem->phone;

    // ✅ Check stock limit
    if ($request->quantity > $phone->stock) {
        return back()->with('error', 'Not enough stock available. Only ' . $phone->stock . ' left.');
    }

    $cartItem->quantity = $request->quantity;
    $cartItem->save();

    return back()->with('success', 'Cart updated successfully!');
}

public function updateStorage(Request $request, $phoneId)
{
    $request->validate([
        'storage' => 'required|string',
    ]);

    // Get the cart item for the current user
    $cartItem = Cart::where('user_id', auth()->id())
                    ->where('phone_id', $phoneId)
                    ->firstOrFail();

    // Update the storage
    $cartItem->storage = $request->storage;
    $cartItem->save();

    return back(); // redirect back to the cart page
}









}
