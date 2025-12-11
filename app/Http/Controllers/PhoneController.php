<?php

namespace App\Http\Controllers;

use App\Models\Blog;
use App\Models\Brand;
use App\Models\Cart;
use App\Models\Category;
use App\Models\Order;
use App\Models\Phone;
use App\Models\Storage;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Validation\Rule;

class PhoneController extends Controller
{
    /**
     * Display a listing of the resource.
     */


public function index()
{

    $userCount = User::count();
    $phonesCount = Phone::count();
    $blogs = Blog::all();
    $blogsCount = Blog::count();
    $orderCount = Order::count();
     $latestOrders = Order::with('phone', 'user')->latest()->take(5)->get();

    $users = User::all();
    $brands = Brand::all();
    $categories = Category::all();
    $storages = Storage::all();
    $latestPhones = Phone::with('category')->latest()->take(5)->get();
    $phones = Phone::with('category')->latest()->get();
    $orders = Order::all();
    // No $phone variable passed
    return view('dashboard.dashboard', compact('categories', 'storages', 'phones', 'users', 'latestOrders', 'userCount', 'phonesCount', 'latestPhones', 'phones','orders', 'brands', 'blogs','blogsCount','orderCount'));
}

public function Home(){

    $cartCount = Cart::where('user_id', Auth::id())->count();

    $newProducts = Phone::inRandomOrder()->take(12)->get();
    $newarrivals = Phone::latest()->take(5)->get();
    $phones = Phone::all();
    $brands = Brand::all();
    return view('dashboard.welcome', compact('brands', 'phones', 'newarrivals', 'newProducts', 'cartCount'));
}

public function faq(){
    return view('faq');
}






    /**
     * Show the form for creating a new resource.
     */
   public function create()
{
    $categories = Category::all();
    $storages = Storage::all();
    return view('dashboard.form', compact('categories', 'storages'));
}

    /**
     * Store a newly created resource in storage.
     */




public function store(Request $request)
{

    // Validate inputs
    $validated = $request->validate([
        'name' => 'required|string|max:255',
        'slug' => 'required|string|max:255',
        'category_id' => 'required|exists:categories,id',
        'brand_id' => 'required|exists:brands,id',
        'price' => 'required|numeric',
        'stock' => 'required|integer|min:0',
        'model' => 'nullable|string',
        'display' => 'nullable|string',
        'resolution' => 'nullable|string',
        'os' => 'nullable|string',
        'chipset' => 'nullable|string',
        'main_camera' => 'nullable|string',
        'selfie_camera' => 'nullable|string',
        'features' => 'nullable|string',
        'battery' => 'nullable|string',
        'charging' => 'nullable|string',
        'charging_port' => 'nullable|string',
        'weight' => 'nullable|string',
        'dimensions' => 'nullable|string',
        'description' => 'nullable',
        'thumbnail' => 'nullable|image|mimes:jpg,jpeg,png,gif|max:10240',
        'storages' => 'nullable|array',
        'storages.*' => 'exists:storages,id'
    ]);


    // Handle file upload
    if ($request->hasFile('thumbnail')) {
    $validated['thumbnail'] = $request->file('thumbnail')->store('thumbnails', 'public');
}

    // Create phone
    $phone = Phone::create($validated);

    // Attach storages (pivot)
    if ($request->filled('storages')) {
        $phone->storages()->sync($request->storages);
    }

  return redirect()->route('dashboard')->with('success', 'Phone created successfully!');

}



    /**
     * Display the specified resource.
     */
public function show($slug)
{
    $phone = Phone::where('slug', $slug)->firstOrFail();

    return view('show', [
        'phone' => $phone,
        'randomPhone' => Phone::inRandomOrder()->take(4)->get()
    ]);
}

    /**
     * Show the form for editing the specified resource.
     */
public function edit($id)
{
    $phone = Phone::with('storages')->findOrFail($id);
    $categories = Category::all();
    $storages = Storage::all();
    return view('dashboard.form', compact('phone', 'categories', 'storages'));
}


    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Phone $phone, $id)
    {
         $phone = Phone::findOrFail($id);

    // Validate input
    $validated = $request->validate([
        'name' => 'required|string|max:255',
        'category_id' => 'required|exists:categories,id',
        'price' => 'required|numeric',
        'model' => 'nullable|string',
        'display' => 'nullable|string',
        'resolution' => 'nullable|string',
        'os' => 'nullable|string',
        'chipset' => 'nullable|string',
        'main_camera' => 'nullable|string',
        'selfie_camera' => 'nullable|string',
        'features' => 'nullable|string',
        'battery' => 'nullable|string',
        'charging' => 'nullable|string',
        'charging_port' => 'nullable|string',
        'weight' => 'nullable|string',
        'dimensions' => 'nullable|string',
        'description' => 'nullable|string',
        'thumbnail' => 'nullable|image|mimes:jpg,jpeg,png,gif|max:10240',
        'storages' => 'nullable|array',
        'storages.*' => 'exists:storages,id'
    ]);

    // Handle thumbnail upload (replace old one if new uploaded)
    if ($request->hasFile('thumbnail')) {
        $validated['thumbnail'] = $request->file('thumbnail')->store('thumbnails', 'public');
    }

    $phone->update($validated);
    $phone->storages()->sync($request->storages ?? []);


    return redirect()->route('dashboard')->with('success', 'Product updated successfully.');


    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Phone $phone, $id)
    {
         $phone = Phone::findOrFail($id);
          $phone->delete();

         return redirect()->route('dashboard')->with('success', 'Phone deleted successfully!');
    }

public function shop(Request $request)
{
    $query = Phone::with('brand');

    // Filter by brand name if query exists
    if ($request->has('brand') && $request->brand != '') {
        $query->whereHas('brand', function ($q) use ($request) {
            $q->where('name', $request->brand);
        });
    }

    // Search feature
    if ($request->has('search') && $request->search != '') {
        $search = $request->search;
        $query->where(function($q) use ($search) {
            $q->where('name', 'LIKE', "%{$search}%")            // phone name
              ->orWhere('model', 'LIKE', "%{$search}%")        // phone model
              ->orWhereHas('brand', function($q2) use ($search) { // brand name
                  $q2->where('name', 'LIKE', "%{$search}%");
              });
        });
    }

    // Price filter
    $minPrice = $request->input('min_price', 0);      // default min price
    $maxPrice = $request->input('max_price', 20000000); // default max price

    $query->whereBetween('price', [$minPrice, $maxPrice]);

    $phones = $query->latest()->paginate(12);
    $brands = \App\Models\Brand::pluck('name');

    return view('shop', compact('phones', 'brands'));
}

public function contact(){
    return view('contact');
}


}
