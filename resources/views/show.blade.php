<x-layout>
    <x-navbar />
<body class="bg-gray-50 dark:bg-gray-900 text-gray-900 dark:text-gray-100 transition-colors duration-500">

  <!-- Container -->
  <div class="max-w-7xl mx-auto p-6">

    <!-- Header with Dark Mode Toggle -->

    <!-- Product Section -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

<div class="relative w-full max-w-md mx-auto">
    <img
        id="mainImage"
        src="{{ asset('storage/'.$phone->thumbnail) }}"
        alt="{{ $phone->model }}"
        class="rounded-2xl shadow-md w-full h-64 object-contain"
    >
</div>


      <!-- Right: Product Info -->
      <div>
        <h1 class="text-2xl font-bold text-gray-900 dark:text-gray-100">{{ $phone->model }}</h1>

        <!-- Price -->
        <div class="mt-4 flex items-center gap-3">
          <span class="font-semibold text-gray-800 dark:text-gray-200">Price:</span>
          <span class="text-red-600 font-bold text-2xl">{{ $phone->price }} Ks</span>
        </div>

        <!-- Storage -->
        <div class="mt-4">
          <span class="font-semibold text-gray-800 dark:text-gray-200">Storage:</span>
          @foreach($phone->storages as $storage)
          <span class="ml-2 bg-gray-200 dark:bg-gray-700 px-3 py-1 rounded-lg text-gray-900 dark:text-gray-100">{{ $storage->name }}</span>
          @endforeach
        </div>

        <!-- Colors -->
        <div class="mt-4">
          <span class="font-semibold text-gray-800 dark:text-gray-200">Color:</span>
          <div class="flex gap-3 mt-2">
            <button class="w-8 h-8 rounded-full bg-black border-2 border-gray-400"></button>
            <button class="w-8 h-8 rounded-full bg-green-200 border-2 border-gray-400"></button>
          </div>
        </div>

        <!-- Buttons -->
        <div class="mt-6 flex gap-4">
            <form action="{{ route('cart.store', $phone->id)}}" method="POST">
            @csrf
          <button class="bg-gray-800 text-white px-6 py-3 rounded-xl font-semibold shadow hover:bg-gray-900 dark:bg-gray-200 dark:text-gray-800">

            Add to Cart

        </button>
        </form>
        </div>

        <!-- Delivery & Payment -->
        <div class="mt-6 border p-4 rounded-xl bg-white shadow-sm dark:bg-gray-800 dark:border-gray-700">
          <h2 class="font-semibold text-lg text-gray-900 dark:text-gray-100">Delivery</h2>
          <p class="text-sm text-gray-600 dark:text-gray-300">Orders delivered within (1) to (2) days depending on your location.</p>
          {{-- <h2 class="font-semibold text-lg mt-4 text-gray-900 dark:text-gray-100">Payment We Accept</h2>
          <div class="flex gap-3 mt-2">
            <img src="https://via.placeholder.com/40" class="w-10 h-10">
            <img src="https://via.placeholder.com/40" class="w-10 h-10">
            <img src="https://via.placeholder.com/40" class="w-10 h-10">
          </div> --}}
        </div>
      </div>
    </div>

    <!-- Specifications -->
    <div class="mt-10 bg-white p-6 rounded-2xl shadow-md dark:bg-gray-800 dark:border dark:border-gray-700">
      <h2 class="text-xl font-bold border-b pb-2 dark:border-gray-600 text-gray-900 dark:text-gray-100">Specification</h2>
      <div class="grid md:grid-cols-2 gap-10 mt-4 text-sm text-gray-900 dark:text-gray-100">
        <p><strong>Model:</strong> {{ $phone->model }}</p>
        <p><strong>Display:</strong> {{ $phone->display }}</p>
        <p><strong>Resolution:</strong> {{ $phone->resolution }}</p>
        <p><strong>OS:</strong> {{ $phone->os }}</p>
        <p><strong>Chipset:</strong> {{ $phone->chipset }}</p>
        <p><strong>Main Camera:</strong> {{ $phone->main_camera }}</p>
        <p><strong>Selfie Camera:</strong> {{ $phone->selfie_camera }}</p>
        <p><strong>Battery:</strong> {{ $phone->battery }}</p>
        <p><strong>Charging:</strong> {{ $phone->charging }}</p>
        <p><strong>Charging Port:</strong> {{ $phone->charging_port }}</p>
        <p><strong>Weight:</strong> {{ $phone->weight }}</p>
        <p><strong>Dimensions:</strong> {{ $phone->dimensions }}</p>
      </div>
    </div>

  </div>

  <!-- JS for image switching & dark mode -->
  <script>
    function changeImage(el) {
      document.getElementById("mainImage").src = el.src;
    }

    function toggleDarkMode() {
      document.documentElement.classList.toggle("dark");
    }
  </script>

</body>
</x-layout>
