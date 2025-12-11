<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;

class AdminOrderController extends Controller
{
    /**
     * Display a listing of all orders.
     *
     * @return \Illuminate\View\View
     */
    public function index()
    {
        $orders = Order::with(['user', 'phone'])->latest()->paginate(15);
        return view('admin.orders.index', compact('orders'));
    }

    /**
     * Update the status of a specific order.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\Order  $order
     * @return \Illuminate\Http\RedirectResponse
     */
    public function updateStatus(Request $request, Order $order)
    {
        $request->validate([
            'status' => 'required|string|in:confirmed,cancelled',
        ]);

        if ($order->status !== 'pending') {
            return back()->with('error', 'This order has already been processed and its status cannot be changed.');
        }

        $order->status = $request->status;
        $order->save();

        return back()->with('success', 'Order status updated successfully!');
    }
}

