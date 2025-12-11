<x-layout>
    <x-navbar />

    <div class="flex min-h-screen bg-gray-50">

        <!-- Sidebar -->
        <aside class="w-1/5 bg-white p-4 rounded shadow space-y-6">

            <!-- Price Filter -->
            <div>
                <h2 class="text-lg font-semibold mb-3">Price Range</h2>
                <div class="relative h-8">
                    <!-- Min Price Slider -->
                    <input type="range" min="0" max="20000000" step="10000"
                           value="{{ request('min_price') ?? 0 }}"
                           id="minPrice" class="w-full absolute z-20" oninput="updateSlider()">
                    <!-- Max Price Slider -->
                    <input type="range" min="0" max="20000000" step="10000"
                           value="{{ request('max_price') ?? 20000000 }}"
                           id="maxPrice" class="w-full absolute z-10" oninput="updateSlider()">
                </div>
                <div class="flex justify-between mt-10 text-gray-600 font-semibold">
                    <span id="minPriceValue">{{ number_format(request('min_price') ?? 0) }} Ks</span>
                    <span id="maxPriceValue">{{ number_format(request('max_price') ?? 20000000) }} Ks</span>
                </div>
                <form method="GET" action="{{ route('shop') }}" class="mt-4">
                    <input type="hidden" name="min_price" id="formMinPrice" value="{{ request('min_price') ?? 0 }}">
                    <input type="hidden" name="max_price" id="formMaxPrice" value="{{ request('max_price') ?? 20000000 }}">
                    <button type="submit"
                            class="w-full px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700 transition">
                        Apply Filter
                    </button>
                </form>
            </div>

            <!-- Brands List -->
            <div>
                <h2 class="text-lg font-semibold mb-3">Brands</h2>
                <ul class="space-y-2">
@foreach($brands as $brand)
<li>
    <a href="{{ route('shop', ['brand' => $brand]) }}"
       class="block px-3 py-2 rounded bg-gray-200 hover:bg-blue-600 hover:text-white transition">
        {{ $brand }}
    </a>
</li>
@endforeach
                    <li>
                        <a href="{{ route('shop') }}"
                           class="block px-3 py-2 rounded bg-red-500 text-white hover:bg-red-600 transition">
                            Clear Filter
                        </a>
                    </li>
                </ul>
            </div>

        </aside>

        <!-- Phone Cards Grid -->
        <div class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6 p-6 flex-1">
            @forelse($phones as $phone)
                <div class="w-full">
                    <div class="group relative bg-white rounded-xl shadow hover:shadow-xl overflow-hidden transition flex flex-col">

                        <!-- Image Section -->
                        <div class="relative flex items-center justify-center bg-gray-50 h-48">
                           <a href="{{ route('phones.show', $phone->slug) }}">
                               <img src="{{ $phone->thumbnail ? asset('storage/' . $phone->thumbnail) : 'https://placehold.co/150x150' }}"
                                    alt="{{ $phone->name }}"
                                    class="max-h-40 object-contain transition-transform duration-300 group-hover:scale-105">
                           </a>

                            <!-- Wishlist & Cart -->
                            <div class="absolute top-2 right-2 flex flex-col space-y-2 opacity-0 group-hover:opacity-100 transition-all duration-300">
                                @auth
                                    @php
                                        $isWishlisted = auth()->user()->wishlist->contains('phone_id', $phone->id);
                                        $inCart = auth()->user()->cart->contains('phone_id', $phone->id);
                                    @endphp

                                    <!-- Wishlist -->
                                    <form action="{{ $isWishlisted ? route('wishlist.destroy', $phone->id) : route('wishlist.store', $phone->id) }}" method="POST">
                                        @csrf
                                        @if($isWishlisted) @method('DELETE') @endif
                                        <button class="bg-white rounded-full p-2 shadow hover:scale-110 transition" type="submit">
                                            <ion-icon name="{{ $isWishlisted ? 'heart' : 'heart-outline' }}"
                                                      class="w-5 h-5 {{ $isWishlisted ? 'text-red-500' : 'text-gray-500 hover:text-red-500' }}"></ion-icon>
                                        </button>
                                    </form>

                                    <!-- Add to Cart -->
                                    <form action="{{ $inCart ? route('cart.destroy', $phone->id) : route('cart.store', $phone->id) }}" method="POST">
                                        @csrf
                                        @if($inCart) @method('DELETE') @endif
                                        <button class="bg-white rounded-full p-2 shadow hover:scale-110 transition" type="submit">
                                            <ion-icon name="{{ $inCart ? 'bag-check-outline' : 'bag-add-outline' }}"
                                                      class="w-5 h-5 {{ $inCart ? 'text-green-500' : 'text-gray-500 hover:text-green-500' }}"></ion-icon>
                                        </button>
                                    </form>
                                @endauth
                            </div>
                        </div>

                        <!-- Text Section -->
                        <div class="p-4 text-center flex flex-col">
                            <div>
                                <h3 class="text-base font-semibold text-gray-800 group-hover:text-blue-600 transition">
                                    <a href="{{ route('phones.show', $phone->slug) }}">{{ $phone->name }}</a>
                                </h3>
                                <p class="text-sm text-gray-500">
                                    <a href="{{ route('phones.show', $phone->slug) }}">{{ $phone->brand->name ?? 'No Brand' }}</a>
                                </p>
                            </div>
                            <p class="mt-2 text-lg font-bold text-green-600">{{ number_format($phone->price) }} Ks</p>
                        </div>
                    </div>
                </div>
            @empty
                <p class="col-span-full text-center text-gray-600 mt-6">No phones found.</p>
            @endforelse
        </div>

    </div>

    <!-- Pagination -->
    <div class="flex justify-center mt-6">
        {{ $phones->withQueryString()->links() }}
    </div>

    <script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
    <script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>

    <!-- Dual Range Slider Script -->
    <script>
        function updateSlider() {
            let min = parseInt(document.getElementById('minPrice').value);
            let max = parseInt(document.getElementById('maxPrice').value);

            if(min > max) {
                let tmp = min;
                min = max;
                max = tmp;
            }

            document.getElementById('minPriceValue').innerText = 'MMK ' + min.toLocaleString();
            document.getElementById('maxPriceValue').innerText = 'MMK ' + max.toLocaleString();
            document.getElementById('formMinPrice').value = min;
            document.getElementById('formMaxPrice').value = max;
        }

        // Initialize values on page load
        updateSlider();
    </script>

</x-layout>
