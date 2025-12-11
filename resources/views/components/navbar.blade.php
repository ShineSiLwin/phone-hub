@props(['cartCount'])
<div class="header-main">

      <div class="container">

<a href="/" class="header-logo">
  <img
    src="{{ url('assets/images/logo/phoneHUB.jpg')}}"
    alt="PhoneHUB"
    class="w-20 h-20 rounded-full object-cover"
  >
</a>


<div class="header-search-container mb-6">
    <form action="" method="GET" class="flex w-full max-w-lg mx-auto" id="searchForm">
        <!-- Search type -->
        <select name="type" id="searchType"
                class="border border-gray-300 rounded-l-full px-7 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
            <option value="shop" {{ request('type') === 'shop' ? 'selected' : '' }}>Phones</option>
            <option value="blogs" {{ request('type') === 'blogs' ? 'selected' : '' }}>Blogs</option>
        </select>

        <!-- Search input -->
        <input
            type="text"
            name="search"
            placeholder="Search phones or blogs..."
            value="{{ request('search') }}"
            class="flex-1 border border-gray-300 px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
        >

        <!-- Search button -->
        <button type="submit"
                class="bg-blue-600 hover:bg-blue-700 text-white px-4 rounded-r-full flex items-center justify-center">
            <ion-icon name="search-outline" class="text-lg"></ion-icon>
        </button>
    </form>
</div>





        <div class="header-user-actions">

          @auth
    <!-- Profile Avatar -->
    <a href="/profile" class="flex items-center">
        <img
            id="nav-avatar"
            src="{{ Auth::user()->avatar ? asset('storage/' . Auth::user()->avatar) : 'https://api.dicebear.com/7.x/adventurer/svg?seed=default' }}"
            alt="Avatar"
            class="w-8 h-8 rounded-full border-2 border-gray-300 shadow"
        />
    </a>

    <!-- Logout Button -->
    <form action="/logout" method="POST">
        @csrf
        <button type="submit"
            class="flex items-center gap-2 px-5 py-2 rounded-lg bg-red-500 text-white font-semibold shadow-md hover:bg-red-600 transition">
            <ion-icon name="log-out-outline" class="text-lg"></ion-icon>
            Log out
        </button>
    </form>
@else
    <!-- Register Button -->
    <a href="/register"
       class="flex items-center gap-2 px-5 py-2 rounded-lg bg-indigo-600 text-white font-semibold shadow-md hover:bg-indigo-700 transition">
       <ion-icon name="person-add-outline" class="text-lg"></ion-icon>
       Register
    </a>
@endauth



          <button class="action-btn">
            <a href="/wishlist">
            <ion-icon name="heart-outline"></ion-icon>
            <span class="count">{{ $wishlistCount }}</span>
            </a>

          </button>

          <a href="/cart" class="action-btn">
            <ion-icon name="bag-handle-outline"></ion-icon>
            <span class="count">{{ $cartCount }}</span>
          </a>

        </div>

      </div>

    </div>

    <nav class="desktop-navigation-menu">

      <div class="container">

  <ul class="desktop-menu-category-list">

    <li class="menu-category"><a href="/" class="menu-title">Home</a></li>
    <li class="menu-category"><a href="/blogs" class="menu-title">Blog</a></li>
    <li class="menu-category"><a href="/shop" class="menu-title">Shop</a></li>
    <li class="menu-category"><a href="/faq" class="menu-title">PhoneHUB FAQs</a></li>
    <li class="menu-category"><a href="/contactus" class="menu-title">PhoneHUB contact us</a></li>
    <li class="menu-category"><a href="/orders" class="menu-title">Orders</a></li>

    @auth
        @if(Auth::user()->is_admin)
            <li class="menu-category">
                <a href="{{ route('dashboard') }}" class="menu-title">Dashboard</a>
            </li>
        @endif
    @endauth

</ul>


      </div>

      <script>
    // Dynamically update form action based on type
    document.getElementById('searchType').addEventListener('change', function() {
        const form = document.getElementById('searchForm');
        form.action = this.value === 'blogs' ? "{{ route('blogs.index') }}" : "{{ route('shop') }}";
    });

    // Trigger once on page load
    document.getElementById('searchType').dispatchEvent(new Event('change'));
</script>

    </nav>
