<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Wishlist - PhoneHUB</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body { font-family: 'Inter', sans-serif; }
  </style>
</head>
<body class="bg-gray-100">



  <!-- Header -->
  <header class="bg-white shadow-sm sticky top-0 z-10">
    <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
<a href="/" class="header-logo">
  <img
    src="{{ url('assets/images/logo/phoneHUB.jpg')}}"
    alt="PhoneHUB"
    class="w-20 h-20 rounded-full object-cover"
  >
</a>
      <a href="/shop" class="px-4 py-2 bg-slate-900 text-white rounded-lg hover:bg-slate-800 transition">⬅ Back to Shop</a>
    </div>
  </header>

  <!-- Wishlist Page -->
  <main class="max-w-7xl mx-auto px-6 py-10">
    <h1 class="text-3xl font-bold text-gray-800 mb-6">My Wishlist ❤️</h1>

    <!-- Wishlist Items -->
    <div id="wishlistItems" class="grid gap-6 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">

@foreach($wishlists as $wishlist)
  <!-- Single Wishlist Card -->
  <div class="bg-white rounded-2xl shadow hover:shadow-lg transition p-4 relative">
    <!-- Remove Button -->
    <button class="absolute top-3 right-3 text-gray-400 hover:text-red-500 transition" title="Remove from Wishlist">✖</button>

    <!-- Product Image -->
    <div class="flex justify-center items-center mb-4">
      <img src="{{ asset('storage/' . $wishlist->phone->thumbnail) }}"
           alt="Phone Image"
           class="max-h-40 w-auto object-contain rounded-lg">
    </div>

    <!-- Phone Name -->
    <h2 class="text-lg font-semibold text-gray-800 text-center">{{ $wishlist->phone->name }}</h2>

    <!-- Price & Button -->
    <div class="flex justify-between items-center mt-4">
      <span class="text-lg font-bold text-slate-900">MMK {{ number_format($wishlist->phone->price) }}</span>
                 <form action="{{ route('cart.store', $wishlist->phone->id)}}" method="POST">
            @csrf
          <button class="px-3 py-2 bg-blue-600 text-white text-sm rounded-lg hover:bg-blue-700 transition">

            Add to Cart

        </button>
        </form>
    </div>
  </div>
@endforeach




    </div>

    <!-- Empty Wishlist Message -->
    <div id="emptyWishlist" class="hidden text-center py-20 text-gray-500">
      <p class="text-xl">Your wishlist is empty 😢</p>
      <a href="/shop" class="mt-4 inline-block px-6 py-3 bg-slate-900 text-white rounded-lg hover:bg-slate-800 transition">Browse Phones</a>
    </div>
  </main>

  <!-- Optional JS -->
  <script>
    // Example: Remove from wishlist (frontend only)
    document.querySelectorAll('button[title="Remove from Wishlist"]').forEach(btn => {
      btn.addEventListener('click', function() {
        this.closest('div').remove();
        const items = document.querySelectorAll('#wishlistItems > div');
        if(items.length === 0){
          document.getElementById('wishlistItems').classList.add('hidden');
          document.getElementById('emptyWishlist').classList.remove('hidden');
        }
      });
    });
  </script>

</body>
</html>
