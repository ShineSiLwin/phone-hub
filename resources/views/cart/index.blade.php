<x-layout>
    <x-navbar />

    <div class="container mx-auto px-6 mt-6">
        <h3 class="text-2xl font-medium text-gray-700 mb-4">My Cart</h3>

        @if($cartItems->count() > 0)
            <table class="min-w-full bg-white rounded-lg shadow overflow-hidden">
                <thead class="bg-gray-50">
                    <tr>
                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Product</th>
                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Storage</th>
                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Quantity</th>
                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Price</th>
                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Action</th>
                    </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                    @foreach($cartItems as $item)
                        <tr>
                            <!-- Product Info -->
                            <td class="px-6 py-4 whitespace-nowrap flex items-center space-x-4">
                                <img src="{{ $item->phone->thumbnail ? asset('storage/' . $item->phone->thumbnail) : 'https://placehold.co/50x50' }}"
                                     alt="{{ $item->phone->name }}"
                                     class="w-12 h-12 object-cover rounded">
                                <span>{{ $item->phone->name ?? 'Product not found' }}</span>
                            </td>

                            <!-- Storage Choice -->
 <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
    <form action="{{ route('cart.updateStorage', $item->phone_id) }}" method="POST">
        @csrf
        @method('PATCH')
        <select name="storage"
                class="border rounded-lg px-3 py-2 text-sm appearance-none pr-6"
                onchange="this.form.submit()">
            @foreach($item->phone->storages as $storage)
                <option value="{{ $storage }}" {{ $item->storage == $storage ? 'selected' : '' }}>
                    {{ $storage->name }}
                </option>
            @endforeach
        </select>
    </form>
</td>


                            <!-- Quantity Control -->
                            <td class="px-6 py-4 whitespace-nowrap">
                                <div class="flex items-center space-x-2">
                                    <!-- Decrement -->
                                    <form action="{{ route('cart.update', $item->phone_id) }}" method="POST">
                                        @csrf
                                        @method('PATCH')
                                        <input type="hidden" name="quantity" value="{{ $item->quantity - 1 }}">
                                        <button type="submit"
                                                class="px-2 py-1 bg-gray-200 rounded hover:bg-gray-300 disabled:opacity-50"
                                                @if($item->quantity <= 1) disabled @endif>-</button>
                                    </form>

                                    <span>{{ $item->quantity }}</span>

                                    <!-- Increment -->
                                    <form action="{{ route('cart.update', $item->phone_id) }}" method="POST">
                                        @csrf
                                        @method('PATCH')
                                        <input type="hidden" name="quantity" value="{{ $item->quantity + 1 }}">
                                        <button type="submit"
                                                class="px-2 py-1 bg-gray-200 rounded hover:bg-gray-300 disabled:opacity-50"
                                                @if($item->quantity >= $item->phone->stock) disabled @endif>+</button>
                                    </form>
                                </div>
                            </td>

                            <!-- Price -->
                            <td class="px-6 py-4 whitespace-nowrap">{{ number_format($item->phone->price * $item->quantity) }} Ks</td>

                            <!-- Remove -->
                            <td class="px-6 py-4 whitespace-nowrap">
                                <form action="{{ route('cart.destroy', $item->phone_id) }}" method="POST">
                                    @csrf
                                    @method('DELETE')
                                    <button class="px-3 py-1 bg-red-500 text-white rounded hover:bg-red-600">Remove</button>
                                </form>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>

            <!-- Cart Total & Checkout -->
            <div class="mt-4 flex justify-between items-center">
                <span class="text-lg font-semibold">
                    Total:
                    {{ number_format($cartItems->sum(fn($i) => $i->quantity * $i->phone->price)) }} Ks
                </span>
                <a href="{{ route('orders.create') }}" class="px-5 py-3 bg-blue-600 text-white rounded hover:bg-blue-500">
                    Proceed to Checkout
                </a>
            </div>

        @else
            <p class="text-gray-600 mt-4">Your cart is empty.</p>
            <a href="{{ route('shop') }}" class="px-5 py-3 bg-blue-600 text-white rounded hover:bg-blue-500 mt-4 inline-block">Shop Now</a>
        @endif
    </div>
</x-layout>
