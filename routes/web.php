<?php

use App\Http\Controllers\Admin\AdminOrderController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\BlogController;
use App\Http\Controllers\CartController;
use App\Http\Controllers\dashboardController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\PhoneController;
use App\Http\Controllers\WishlistController;
use App\Http\Middleware\AdminMiddleware;
use App\Models\Phone;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Dashboard\BlogController as DashboardBlogController;
Route::get('/',[PhoneController::class, 'Home']);

//dashboard Routes
Route::middleware(['auth', 'admin'])->group(function () {
    Route::get('/dashboard', [PhoneController::class, 'index'])->name('dashboard')->middleware(AdminMiddleware::class);
});

Route::post('/dashboard/store', [PhoneController::class, 'store']);
Route::get('/phones/create', [PhoneController::class, 'create'])->name('phones.create');

Route::get('/admin/orders', [AdminOrderController::class, 'index'])->name('orders.index');

    // Route to handle the status update
Route::patch('/admin/orders/{order}/update-status', [AdminOrderController::class, 'updateStatus'])->name('admin.orders.updateStatus');


Route::get('/phones/{id}/edit', [PhoneController::class, 'edit'])->name('phones.edit');
Route::put('/phones/{id}', [PhoneController::class, 'update'])->name('phones.update');
Route::delete('/phones/{id}', [PhoneController::class, 'destroy'])->name('phones.destroy');
// Route::get('/shop', [PhoneController::class, 'shop'])->name('shop');

// login routes
Route::get('/register', [AuthController::class,'create'])->middleware('guest');
Route::post('/register', [AuthController::class,'store'])->middleware('guest');
Route::get('/login', [AuthController::class,'login'])->middleware('guest');
Route::post('/login', [AuthController::class,'post_login'])->middleware('guest');
Route::post('/logout', [AuthController::class,'logout'])->middleware('auth');
Route::post('/profile/update', [AuthController::class, 'update'])->name('profile.update');


//phone routes
Route::get('/phones/{slug}', [PhoneController::class, 'show'])->name('phones.show');
Route::get('/shop',[PhoneController::class, 'shop'])->name('shop');

//blog routes
Route::get('/blogs',[BlogController::class, 'index'])->name('blogs.index');
Route::get('/blogs/{slug}',[BlogController::class, 'show'])->name('blogs.show');
Route::post('/blogs/store',[BlogController::class, 'store'])->name('blogs.store');
Route::get('/blogs/{slug}',[BlogController::class, 'show'])->name('blogs.show');


Route::put('/dashboard/blogs/{blog}', [DashboardBlogController::class, 'update'])->name('dashboard.blogs.update');
Route::delete('/dashboard/blogs/{blog}', [DashboardBlogController::class, 'destroy'])->name('dashboard.blogs.destroy');



// profile routes
Route::get('/profile', [dashboardController::class, 'profile'])->name('profile');
Route::put('/profile/update', [dashboardController::class, 'update'])->name('profile.update');

Route::middleware('auth')->group(function () {
    Route::get('/wishlist', [WishlistController::class, 'index'])->name('wishlist.index');
    Route::post('/wishlist/{phone}', [WishlistController::class, 'store'])->name('wishlist.store');
    Route::delete('/wishlist/{phone}', [WishlistController::class, 'destroy'])->name('wishlist.destroy');
});

Route::middleware('auth')->group(function () {
    Route::get('/cart', [CartController::class, 'index'])->name('cart.index');
    Route::patch('/cart/{phone}', [CartController::class, 'update'])->name('cart.update');
    // Route::get('/cart', [CartController::class, 'index'])->name('cart.index');
    Route::post('/cart/{phone}', [CartController::class, 'store'])->name('cart.store');
    Route::delete('/cart/{phone}', [CartController::class, 'destroy'])->name('cart.destroy');
Route::patch('/cart/{phone}/storage', [CartController::class, 'updateStorage'])->name('cart.updateStorage');


});


Route::middleware('auth')->group(function () {
    Route::get('/orders', [OrderController::class, 'index'])->name('orders.index');
    Route::get('/orders/create', [OrderController::class, 'create'])->name('orders.create');
    Route::post('/orders', [OrderController::class, 'store'])->name('orders.store');
    Route::get('/orders/success', [OrderController::class, 'success'])->name('orders.success');
    Route::patch('/orders/{order}/storage', [OrderController::class, 'updateStorage'])->name('orders.updateStorage');

});

Route::get('/contactus',[PhoneController::class,'contact']);

Route::post('/blogs/{blog}/comment', [BlogController::class, 'comment'])
     ->middleware('auth')
     ->name('blogs.comment');

     Route::middleware('auth')->group(function () {
    Route::patch('/comments/{comment}', [BlogController::class, 'update'])->name('blogs.comment.update');
    Route::delete('/comments/{comment}', [BlogController::class, 'destroy'])->name('blogs.comment.destroy');
});

Route::get('/faq',[PhoneController::class,'faq']);







