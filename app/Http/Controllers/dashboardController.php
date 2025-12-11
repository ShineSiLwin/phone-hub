<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Phone;
use App\Models\Storage;
use Illuminate\Http\Request;

class dashboardController extends Controller
{

public function create() {
    $categories = Category::all();
    $storages = Storage::all();
    return view('dashboard.dashboard', compact('categories', 'storages'));
}

public function index()
{
    $categories = Category::all();
    $storages = Storage::all();
    $phones = Phone::with('category')->latest()->get();

    // Fetch latest products for the "Recent Products" section
    $latestProducts = Phone::with('category')->latest()->take(5)->get();

    return view('dashboard.dashboard', compact(
        'categories',
        'storages',
        'phones',
        'latestProducts'
    ));
}

public function profile(){
    $user = auth()->user();
    return view('dashboard.profile', compact('user'));
}

public function update(Request $request)
{
    $user = auth()->user();

    // Validate inputs
    $validated = $request->validate([
        'name' => 'required|string|max:255',
        'email' => 'required|email|max:255|unique:users,email,' . $user->id,
        'password' => 'nullable|string|min:6', // optional
    ]);

    // Update fields
    $user->name = $validated['name'];
    $user->email = $validated['email'];

    // Only update password if user entered it
    if (!empty($validated['password'])) {
        $user->password = bcrypt($validated['password']);
    }

    $user->save();

    return redirect()->back()->with('success', 'Profile updated successfully.');
}




}
