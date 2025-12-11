<?php

namespace App\Providers;

use Illuminate\Support\Facades\View;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
View::composer('components.navbar', function ($view) {
        $cartCount = Auth::check() ? Auth::user()->cart()->count() : 0;
         $wishlistCount = Auth::check() ? Auth::user()->wishlist()->count() : 0;
         $view->with(compact('cartCount', 'wishlistCount'));
    });
    }
}
