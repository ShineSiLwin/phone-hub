<?php

namespace App\Http\Controllers;

use App\Models\Order;
use App\Models\Cart;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class OrderController extends Controller
{
    /**
     * Show the checkout page.
     */
    public function create()
    {
        $cartItems = Cart::where('user_id', Auth::id())->with('phone')->get();
        if ($cartItems->isEmpty()) {
            return redirect()->route('products.index')->with('error', 'Your cart is empty.');
        }

        $total = $cartItems->sum(fn($item) => $item->phone->price * $item->quantity);

        return view('orders.create', compact('cartItems', 'total'));
    }

    /**
     * Store a new order.
     */
public function store(Request $request)
{
    $request->validate([
        'payment_method' => 'required|string|in:kpay,wavepay,card',
        'receipt' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048',
    ]);

    $cartItems = Cart::where('user_id', Auth::id())->with('phone')->get();

    if ($cartItems->isEmpty()) {
        return redirect()->route('products.index')->with('error', 'Your cart is empty.');
    }

    DB::beginTransaction();
    try {
        // ✅ Check stock before creating orders
        foreach ($cartItems as $item) {
            if ($item->quantity > $item->phone->stock) {
                return redirect()->route('cart.index')
                    ->with('error', $item->phone->name . ' only has ' . $item->phone->stock . ' left.');
            }
        }

        // Upload receipt
        $receiptPath = $request->file('receipt')->store('receipts', 'public');

        // Create orders + reduce stock
        foreach ($cartItems as $item) {
            Order::create([
                'user_id' => Auth::id(),
                'phone_id' => $item->phone_id,
                'quantity' => $item->quantity,
                'status' => 'pending',
                'receipt' => $receiptPath,
            ]);

            // ✅ Reduce stock
            $phone = $item->phone;
            $phone->stock -= $item->quantity;
            $phone->save();
        }

        // Clear cart
        Cart::where('user_id', Auth::id())->delete();

        DB::commit();

        return redirect()->route('orders.success')->with('success', 'Order placed successfully!');
    } catch (\Exception $e) {
        DB::rollBack();
        return redirect()->route('cart.index')->with('error', 'Something went wrong. Please try again.');
    }
}


    public function index()
{
    $orders = Order::where('user_id', Auth::id())
                   ->with('phone')
                   ->latest()
                   ->get();

    return view('orders.index', compact('orders'));
}

    /**
     * Success page after order placement.
     */
    public function success()
    {
        return view('orders.success');
    }

    public function updateStorage(Request $request, Order $order)
{
    $request->validate([
        'storage' => 'required|string',
    ]);

    $order->update(['storage' => $request->storage]);

    return back()->with('success', 'Storage updated!');
}

}
