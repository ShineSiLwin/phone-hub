<x-layout>
    <x-navbar></x-navbar>
<div class="container mx-auto px-6 text-center mt-20">
    <h2 class="text-3xl font-bold text-green-600">Order Placed Successfully!</h2>
    <p class="mt-4 text-gray-700">Thank you for your purchase. You can view your orders below.</p>
            <div class="mt-6 flex justify-center items-center">
        <a href="{{ route('orders.index') }}" class="w-[250px] px-5 py-3 font-medium text-white bg-blue-600 rounded-md hover:bg-blue-500">
            View My Orders
        </a>
        <a href="{{ route('shop') }}" class="w-[250px] px-5 py-3 font-medium text-white bg-gray-600 rounded-md hover:bg-gray-500 ml-4">
            Continue Shopping
        </a>

    </div>

</div>
</x-layout>

