<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Mini E‑Commerce Dashboard</title>
  <!-- TailwindCSS CDN -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          boxShadow: {
            soft: '0 10px 30px rgba(0,0,0,0.06)'
          }
        }
      }
    }
  </script>
  <!-- Chart.js for quick charts -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/flowbite@3.1.2/dist/flowbite.min.css" rel="stylesheet" />
  <style>
    html, body { font-family: Inter, ui-sans-serif, system-ui, -apple-system, Segoe UI, Roboto, Helvetica, Arial, 'Apple Color Emoji', 'Segoe UI Emoji'; }
    dialog::backdrop { background: rgba(0,0,0,.4); }
  </style>
</head>

<body class="bg-slate-50 text-slate-800">
  <!-- App Shell -->
  <div class="min-h-screen grid grid-cols-1 lg:grid-cols-[260px_1fr]">
    <!-- Sidebar -->
    <aside class="bg-white shadow-soft lg:h-screen lg:sticky lg:top-0 p-4 flex lg:flex-col gap-4 items-center lg:items-stretch">
      <div class="flex items-center gap-2">
        <div class="w-9 h-9 rounded-2xl bg-black"></div>
        <span class="font-semibold text-lg"><a href="/">PhoneHUB</a></span>
      </div>
      <nav class="flex lg:flex-col gap-2 w-full">
        <button data-nav="dashboard" class="nav-btn active px-3 py-2 rounded-xl hover:bg-slate-100 text-left">🏠 Dashboard</button>
        <button data-nav="products" class="nav-btn px-3 py-2 rounded-xl hover:bg-slate-100 text-left">📦 Products</button>
        <button data-nav="orders" class="nav-btn px-3 py-2 rounded-xl hover:bg-slate-100 text-left">📰 Blogs</button>
        <button data-nav="customers" class="nav-btn px-3 py-2 rounded-xl hover:bg-slate-100 text-left">👤 Customers</button>
       <a href="/admin/orders" class="nav-btn px-3 py-2 rounded-xl hover:bg-slate-100 text-left">
            🧾 Orders</a>


        {{-- <button id="exportBtn" class="mt-2 px-3 py-2 rounded-xl bg-slate-900 text-white hover:bg-slate-800">⬇️ Export JSON</button> --}}
      </nav>
      <div class="mt-auto hidden lg:block text-xs text-slate-500">Data stored in your browser via IndexedDB.</div>
    </aside>

    <!-- Main -->
    <main class="p-4 lg:p-8">
      <!-- Topbar -->
      <div class="flex items-center justify-between gap-4 mb-6">

            @if (session('success'))
    <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-4" role="alert">
        <strong class="font-bold">Success!</strong>
        <span class="block sm:inline">{{ session('success') }}</span>
    </div>
@endif

        <h1 class="text-2xl lg:text-3xl font-bold">Dashboard</h1>
        <div class="flex items-center gap-2">
          <input id="globalSearch" type="search" placeholder="Search products, orders…" class="hidden lg:block bg-white border border-slate-200 rounded-xl px-3 py-2 w-72 focus:outline-none focus:ring-2 focus:ring-slate-300"/>
          <button id="seedBtn" class="px-3 py-2 rounded-xl bg-white border border-slate-200 hover:bg-slate-100">↻ Reseed</button>
        </div>
      </div>

      <!-- Views -->
     <section id="view-dashboard" class="view space-y-6">
    <!-- KPI Cards -->
    <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
        <div class="bg-white rounded-2xl p-4 shadow-soft">
            <div class="text-sm text-slate-500">Blogs</div>
            <div id="kpi-revenue" class="text-2xl font-semibold">{{ $blogsCount }}</div>
        </div>
        <div class="bg-white rounded-2xl p-4 shadow-soft">
            <div class="text-sm text-slate-500">Phones</div>
            <div id="kpi-orders" class="text-2xl font-semibold">{{ $phonesCount }}</div>
        </div>
        <div class="bg-white rounded-2xl p-4 shadow-soft">
            <div class="text-sm text-slate-500">Customers</div>
            <div id="kpi-customers" class="text-2xl font-semibold">{{ $userCount }}</div>
        </div>
        <div class="bg-white rounded-2xl p-4 shadow-soft">
            <div class="text-sm text-slate-500">Orders</div>
            <div id="kpi-aov" class="text-2xl font-semibold">{{ $orderCount }}</div>
        </div>
    </div>

    <!-- Latest Phones & Recent Orders -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-4 mt-6">
        <!-- Latest Phones -->
        <div class="bg-white rounded-2xl p-4 shadow-soft">
            <div class="flex items-center justify-between mb-2">
                <h2 class="font-semibold">Latest Phones</h2>
                <a href="" class="text-sm text-slate-600 hover:underline">View all</a>
            </div>
            <ul class="space-y-3 text-sm">
                @forelse($latestPhones as $phone)
                    <li class="flex justify-between items-center border-b border-gray-100 py-2">
                        <span>{{ $phone->name }}</span>
                        <span class="text-gray-500">{{ number_format($phone->price) }} Ks</span>
                    </li>
                @empty
                    <li class="text-gray-500">No phones added yet.</li>
                @endforelse
            </ul>
        </div>

        <!-- Recent Orders -->
        <div class="bg-white rounded-2xl p-4 shadow-soft">
            <div class="flex items-center justify-between mb-2">
                <h2 class="font-semibold">Recent Orders</h2>
                <a href="{{ route('orders.index') }}" class="text-sm text-slate-600 hover:underline">View all</a>
            </div>
            <ul class="space-y-3 text-sm">
                @forelse($latestOrders as $order)
                    <li class="flex justify-between items-center border-b border-gray-100 py-2">
                        <div>
                            <span class="font-medium">{{ $order->user->name }}</span>
                            <span class="text-gray-500">- {{ $order->phone->name ?? 'No Phone' }}</span>
                        </div>
                        <span class="text-gray-500 font-semibold">{{ number_format($order->total) }} Ks</span>
                    </li>
                @empty
                    <li class="text-gray-500">No orders yet.</li>
                @endforelse
            </ul>
        </div>
    </div>
</section>

<!-- Optional Chart JS -->



<section id="view-products" class="view hidden space-y-4">
    <div class="flex items-center justify-between">
        <h2 class="text-xl font-semibold">Products</h2>
        <div class="flex gap-2">
            <input id="productSearch" type="search" placeholder="Search products"
                   class="bg-white border border-slate-200 rounded-xl px-3 py-2 w-56"/>
            <button id="addProductBtn"
                    class="px-3 py-2 rounded-xl bg-slate-900 text-white hover:bg-slate-800">
                + Add Product
            </button>
        </div>
    </div>

    <div class="bg-white rounded-2xl shadow-soft overflow-hidden">
        <table class="w-full text-sm">
            <thead class="bg-slate-50 text-slate-600">
            <tr>
                <th class="text-left p-3">Name</th>
                <th class="text-left p-3">Category</th>
                <th class="text-right p-3">Price</th>
                <th class="text-right p-3">Stock</th>
                <th class="text-right p-3">Storage</th>
                <th class="p-3 text-right">Actions</th>
            </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
            @foreach($phones as $phone)
                <tr>
                    <td class="px-4 py-2">{{ $phone->name }}</td>
                    <td class="px-4 py-2">{{ $phone->category->name ?? 'N/A' }}</td>
                    <td class="px-4 py-2">MMK{{ number_format($phone->price, 2) }}</td>
                    <td class="px-4 py-2">{{ $phone->stock }}</td>
                    <td class="px-4 py-2">
                        @foreach($phone->storages as $storage)
                            <span class="px-2 py-1 bg-gray-200 rounded text-xs">{{ $storage->name }}</span>
                        @endforeach
                    </td>

                    <td class="px-4 py-2 flex space-x-2">
                        <!-- Edit button -->
                        <button data-modal-target="edit-modal-{{ $phone->id }}"
                                data-modal-toggle="edit-modal-{{ $phone->id }}"
                                class="px-3 py-2 rounded-xl bg-blue-600 text-white hover:bg-blue-700 text-sm">
                            Edit
                        </button>

                        <!-- Main modal -->
                        <div id="edit-modal-{{ $phone->id }}" tabindex="-1" aria-hidden="true"
                             class="hidden overflow-y-auto overflow-x-hidden fixed top-0 right-0 left-0 z-50 justify-center items-center w-full md:inset-0 h-[calc(100%-1rem)] max-h-full">
                            <div class="relative p-4 w-full max-w-md max-h-full">
                                <!-- Modal content -->
                                <div class="relative bg-white rounded-lg shadow-lg dark:bg-gray-800">
                                    <!-- Modal header -->
                                    <div class="flex items-center justify-between p-4 md:p-5 border-b rounded-t dark:border-gray-600 border-gray-200">
                                        <h3 class="text-xl font-semibold text-gray-900 dark:text-white">
                                            Edit Form
                                        </h3>
                                        <button type="button"
                                                class="text-gray-400 bg-transparent hover:bg-gray-200 hover:text-gray-900 rounded-lg text-sm w-8 h-8 ms-auto inline-flex justify-center items-center dark:hover:bg-gray-600 dark:hover:text-white"
                                                data-modal-hide="edit-modal-{{ $phone->id }}">
                                            <svg class="w-3 h-3" aria-hidden="true" xmlns="http://www.w3.org/2000/svg"
                                                 fill="none" viewBox="0 0 14 14">
                                                <path stroke="currentColor" stroke-linecap="round"
                                                      stroke-linejoin="round" stroke-width="2"
                                                      d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"/>
                                            </svg>
                                            <span class="sr-only">Close modal</span>
                                        </button>
                                    </div>
                                    <!-- Modal body -->
                                    <div class="p-4 md:p-5">
                                        <form method="POST" action="{{ route('phones.update', $phone->id) }}" enctype="multipart/form-data" id="productForm" class="bg-white rounded-2xl p-6 space-y-4">
                                            @csrf
                                            @method('PUT')
                                            <div class="flex items-center justify-between">
                                                <h3 class="text-lg font-semibold" id="productDialogTitle">Add Product</h3>
                                                <button type="button" onclick="productDialog.close()">✖</button>
                                            </div>
                                            <input type="hidden" id="productId"/>
                                            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                                                <label class="space-y-1">
                                                    <span class="text-sm">Name</span>
                                                    <input id="productTitle" value="{{old('name', $phone->name)}}" name="name" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Model</span>
                                                    <input id="productTitle" name="model" value="{{old('model'), $phone->model}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Slug</span>
                                                    <input id="productTitle" name="slug" value="{{old('slug', $phone->slug)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <div>
                                                    <label for="category_id" class="block text-sm font-medium text-gray-700 mb-2">Choose Category</label>
                                                    <select id="productCategory" name="category_id"
                                                            class="block w-full rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500 p-2 border">
                                                        <option value="">-- Select Category --</option>
                                                        @foreach($categories as $category)
                                                            <option value="{{ $category->id }}"
                                                                {{ old('category_id', $phone->category_id ?? '') == $category->id ? 'selected' : '' }}>
                                                                {{ $category->name }}
                                                            </option>
                                                        @endforeach
                                                    </select>
                                                </div>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Price</span>
                                                    <input id="productPrice" name="price" value="{{old('price', $phone->price)}}" type="number" min="0" step="0.01" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>
                                                <label class="space-y-1">
                                                    <span class="text-sm">Stock</span>
                                                    <input id="productStock" type="number" value="{{old('stock', $phone->stock)}}" name="stock" min="0" step="1" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Display</span>
                                                    <input id="productTitle" name="display" value="{{old('display', $phone->display)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Resolution</span>
                                                    <input id="productTitle" name="resolution" value="{{old('resolution', $phone->resolution)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">OS</span>
                                                    <input id="productTitle" name="os" value="{{old('os', $phone->os)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Chipset</span>
                                                    <input id="productTitle" name="chipset" value="{{old('chipset', $phone->chipset)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Main Camera</span>
                                                    <input id="productTitle" name="main_camera" value="{{old('main_camera', $phone->main_camera)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Selfie Camera</span>
                                                    <input id="productTitle" name="selfie_camera" value="{{old('selfie_camera', $phone->selfie_camera)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Features</span>
                                                    <input id="productTitle" name="features" value="{{old('features', $phone->features)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Battery</span>
                                                    <input id="productTitle" name="battery" value="{{old('battery', $phone->battery)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Charging</span>
                                                    <input id="productTitle" name="charging" value="{{old('charging', $phone->charging)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Charging Port</span>
                                                    <input id="productTitle" name="charging_port" value="{{old('charging_port', $phone->charging_port)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Weight</span>
                                                    <input id="productTitle" name="weight" value="{{old('weight', $phone->weight)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Dimensions</span>
                                                    <input id="productTitle" name="dimensions" value="{{old('dimensions', $phone->dimensions)}}" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>

                                                <label class="space-y-1">
                                                    <span class="text-sm">Description</span>
                                                    <textarea name="description" value="{{old('description', $phone->description)}}" id="productTitle" cols="25" rows="4"></textarea>
                                                </label>

                                                <div class="grid grid-cols-2 gap-3 mb-6">
                                                    @foreach($storages as $storage)
                                                        <label class="flex items-center space-x-2">
                                                            <input type="checkbox" id="productTitle" name="storages[]"
                                                                   value="{{ $storage->id }}"
                                                                   class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500">
                                                            <span class="text-gray-700 text-sm">{{ $storage->name }}</span>
                                                        </label>
                                                    @endforeach
                                                </div>

                                                <label class="md:col-span-2 space-y-1">
                                                    <span class="text-sm">Image URL (optional)</span>
                                                    <input id="productImage" value="{{old('thumbnail', $phone->thumbnail)}}" name="thumbnail" type="file" placeholder="https://" class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
                                                </label>
                                            </div>
                                            <div class="flex justify-end gap-2 pt-2">
                                                <button type="submit" class="px-3 py-2 rounded-xl bg-slate-900 text-white">Save</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Delete button -->
                        <form action="{{ route('phones.destroy', $phone->id) }}" method="POST" onsubmit="return confirm('Are you sure?');">
                            @csrf
                            @method('DELETE')
                            <button type="submit"
                                    class="px-2 py-1 bg-red-500 text-white rounded hover:bg-red-600 text-sm">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>
            @endforeach
            </tbody>
        </table>
    </div>
</section>


      <section id="view-orders" class="view hidden space-y-4">
        <div class="flex items-center justify-between">
          <h2 class="text-xl font-semibold">Blogs</h2>


<!-- Modal toggle -->
<button data-modal-target="crud-modal" data-modal-toggle="crud-modal" class="block text-white bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center dark:bg-blue-600 dark:hover:bg-blue-700 dark:focus:ring-blue-800" type="button">
  + Add New Blogs
</button>

<!-- Main modal -->
<div id="crud-modal" tabindex="-1" aria-hidden="true" class="hidden overflow-y-auto overflow-x-hidden fixed top-0 right-0 left-0 z-50 justify-center items-center w-full md:inset-0 h-[calc(100%-1rem)] max-h-full">
    <div class="relative p-4 w-full max-w-md max-h-full">
        <!-- Modal content -->
        <div class="relative bg-white rounded-lg shadow-sm dark:bg-gray-700">
            <!-- Modal header -->
            <div class="flex items-center justify-between p-4 md:p-5 border-b rounded-t dark:border-gray-600 border-gray-200">
                <h3 class="text-lg font-semibold text-gray-900 dark:text-white">
                    Create New Blog
                </h3>
                <button type="button" class="text-gray-400 bg-transparent hover:bg-gray-200 hover:text-gray-900 rounded-lg text-sm w-8 h-8 ms-auto inline-flex justify-center items-center dark:hover:bg-gray-600 dark:hover:text-white" data-modal-toggle="crud-modal">
                    <svg class="w-3 h-3" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 14 14">
                        <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6"/>
                    </svg>
                    <span class="sr-only">Close modal</span>
                </button>
            </div>
            <!-- Modal body -->
           <form class="p-4 md:p-5" action="{{ route('blogs.store') }}" enctype="multipart/form-data" method="POST">
    @csrf

    <div class="grid gap-4 mb-4 grid-cols-2">

        {{-- Title --}}
        <div class="col-span-2">
            <label for="title" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Title</label>
            <input type="text" name="title" id="title"
                   class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg
                          focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5
                          dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white
                          dark:focus:ring-primary-500 dark:focus:border-primary-500"
                   placeholder="Enter blog title" required>
        </div>

        {{-- Slug --}}
        <div class="col-span-2 sm:col-span-1">
            <label for="slug" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Slug</label>
            <input type="text" name="slug" id="slug"
                   class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg
                          focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5
                          dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white
                          dark:focus:ring-primary-500 dark:focus:border-primary-500"
                   placeholder="Enter slug" required>
        </div>

        {{-- Category --}}
        <div class="col-span-2 sm:col-span-1">
            <label for="category" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Category</label>
            <select id="category" name="category_id"
                    class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg
                           focus:ring-primary-500 focus:border-primary-500 block w-full p-2.5
                           dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white
                           dark:focus:ring-primary-500 dark:focus:border-primary-500">
                <option value="">-- Select Category --</option>
                @foreach($categories as $category)
                    <option value="{{ $category->id }}">{{ $category->name }}</option>
                @endforeach
            </select>
        </div>

        {{-- Brand --}}
        <div class="col-span-2 sm:col-span-1">
            <label for="brand" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Brand</label>
            <select id="brand" name="brand_id"
                    class="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg
                           focus:ring-primary-500 focus:border-primary-500 block w-full p-2.5
                           dark:bg-gray-600 dark:border-gray-500 dark:placeholder-gray-400 dark:text-white
                           dark:focus:ring-primary-500 dark:focus:border-primary-500">
                <option value="">-- Select Brand --</option>
                @foreach($brands as $brand)
                    <option value="{{ $brand->id }}">{{ $brand->name }}</option>
                @endforeach
            </select>
        </div>

        {{-- Body / Description --}}
        <div class="col-span-2">
            <label for="body" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Blog Content</label>
            <textarea name="content" id="body" rows="4"
                      class="block p-2.5 w-full text-sm text-gray-900 bg-gray-50 rounded-lg border border-gray-300
                             focus:ring-blue-500 focus:border-blue-500 dark:bg-gray-600 dark:border-gray-500
                             dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500"
                      placeholder="Write blog content here"></textarea>
        </div>

        {{-- Image --}}
        <div class="col-span-2">
            <label for="image" class="block mb-2 text-sm font-medium text-gray-900 dark:text-white">Upload Image</label>
            <input type="file" name="thumbnail" id="image"
                   class="block w-full text-sm text-gray-900 bg-gray-50 rounded-lg border border-gray-300
                          cursor-pointer focus:outline-none focus:ring-1 focus:ring-blue-500
                          dark:bg-gray-600 dark:border-gray-500 dark:text-gray-400">
        </div>

    </div>

    {{-- Submit Button --}}
    <button type="submit"
            class="text-white inline-flex items-center bg-blue-700 hover:bg-blue-800 focus:ring-4 focus:outline-none
                   focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center dark:bg-blue-600
                   dark:hover:bg-blue-700 dark:focus:ring-blue-800">
        <svg class="me-1 -ms-1 w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M10 5a1 1 0 011 1v3h3a1 1 0 110 2h-3v3a1 1 0 11-2 0v-3H6a1 1 0 110-2h3V6a1 1 0 011-1z" clip-rule="evenodd"></path>
        </svg>
        Add New Blog
    </button>
</form>

        </div>
    </div>
</div>

        </div>
<div class="bg-white rounded-2xl shadow-soft overflow-hidden">
  <table class="w-full text-sm">
    <thead class="bg-slate-50 text-slate-600">
      <tr>
        <th class="text-left p-3">Blogs #</th>
        <th class="text-left p-3">Blog Category</th>
        <th class="text-left p-3">Title</th>
        <th class="text-left p-3">Date</th>
        <th class="text-center p-3">Actions</th>
      </tr>
    </thead>

    <tbody id="ordersTbody">
      @foreach($blogs as $index => $blog)
        <tr class="border-b hover:bg-gray-50">
          <td class="px-4 py-2">{{ $index + 1 }}</td>
          <td class="px-4 py-2">{{ $blog->category->name}}</td>
          <td class="px-4 py-2">{{ $blog->title }}</td>
          <td class="px-4 py-2">{{ $blog->created_at->format('d M Y') }}</td>
          <td class="px-4 py-2 text-center flex gap-2 justify-center items-center">

            <!-- Edit Button -->
            <button data-modal-target="edit-blog-{{ $blog->id }}" data-modal-toggle="edit-blog-{{ $blog->id }}"
                class="block text-white bg-blue-600 hover:bg-blue-700 focus:ring-4 focus:outline-none focus:ring-blue-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center transition duration-300 ease-in-out">
                Edit
            </button>

            <!-- Delete Button -->
<form action="{{ route('dashboard.blogs.destroy', $blog->id) }}" method="POST"
      onsubmit="return confirm('Are you sure you want to delete this blog?')">
    @csrf
    @method('DELETE')
    <button type="submit"
            class="block text-white bg-red-500 hover:bg-red-600 focus:ring-4 focus:outline-none focus:ring-red-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center transition duration-300 ease-in-out">
        Delete
    </button>
</form>


            <!-- Edit Modal -->
            <div id="edit-blog-{{ $blog->id }}" tabindex="-1" aria-hidden="true"
                 class="hidden overflow-y-auto overflow-x-hidden fixed top-0 right-0 left-0 z-50 justify-center items-center w-full md:inset-0 h-[calc(100%-1rem)] max-h-full">
                <div class="relative p-4 w-full max-w-md max-h-full">
                    <!-- Modal content -->
                    <div class="relative bg-white rounded-lg shadow-lg dark:bg-gray-800">
                        <!-- Modal header -->
                        <div class="flex items-center justify-between p-4 md:p-5 border-b rounded-t border-gray-200 dark:border-gray-600">
                            <h3 class="text-xl font-semibold text-gray-900 dark:text-white">
                                Edit Blog
                            </h3>
                            <button type="button" data-modal-hide="edit-blog-{{ $blog->id }}"
                                    class="text-gray-400 bg-transparent hover:bg-gray-200 hover:text-gray-900 rounded-lg text-sm w-8 h-8 ms-auto inline-flex justify-center items-center dark:hover:bg-gray-600 dark:hover:text-white">
                                <svg class="w-3 h-3" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" fill="none"
                                     viewBox="0 0 14 14">
                                    <path stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                          d="m1 1 6 6m0 0 6 6M7 7l6-6M7 7l-6 6" />
                                </svg>
                                <span class="sr-only">Close modal</span>
                            </button>
                        </div>
                        <!-- Modal body -->
                        <div class="p-4 md:p-5">
                            <form method="POST" action="{{ route('dashboard.blogs.update', $blog->id) }}" enctype="multipart/form-data">
                                @csrf
                                @method('PUT')

                                <div class="space-y-4">
                                    <label class="block">
                                        <span class="text-sm text-gray-700">Title</span>
                                        <input type="text" name="title" value="{{ old('title', $blog->title) }}" required
                                               class="w-full border border-slate-200 rounded-xl px-3 py-2 focus:ring focus:ring-blue-300" />
                                    </label>

                                    <label class="block">
                                        <span class="text-sm text-gray-700">Content</span>
                                        <textarea name="content" rows="4" required
                                                  class="w-full border border-slate-200 rounded-xl px-3 py-2 focus:ring focus:ring-blue-300">{{ old('content', $blog->content) }}</textarea>
                                    </label>

                                    <label class="block">
                                        <span class="text-sm text-gray-700">Category</span>
                                        <select name="category_id"
                                                class="w-full border border-slate-200 rounded-xl px-3 py-2 focus:ring focus:ring-blue-300">
                                            <option value="">-- Select Category --</option>
                                            @foreach($categories as $category)
                                                <option value="{{ $category->id }}"
                                                        {{ old('category_id', $blog->category_id) == $category->id ? 'selected' : '' }}>
                                                    {{ $category->name }}
                                                </option>
                                            @endforeach
                                        </select>
                                    </label>
                                </div>

                                <div class="flex justify-end gap-2 pt-4">
                                    <button type="button" data-modal-hide="edit-blog-{{ $blog->id }}"
                                            class="px-3 py-2 rounded-xl bg-gray-300 text-gray-800">
                                        Cancel
                                    </button>
                                    <button type="submit"
                                            class="px-3 py-2 rounded-xl bg-blue-600 text-white hover:bg-blue-700">
                                        Save
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

          </td>
        </tr>
      @endforeach
    </tbody>
  </table>
</div>





<!-- Modal -->
<div x-data="{ showModal: false, blogId: null, title: '', content: '' }"
     x-show="showModal"
     class="fixed inset-0 bg-black/50 flex items-center justify-center z-50"
     style="display:none;">
  <div class="bg-white p-6 rounded-xl shadow-xl w-full max-w-lg">
    <h2 class="text-xl font-semibold mb-4">Edit Blog</h2>

    <form :action="`/blogs/${blogId}`" method="POST">
      @csrf
      @method('PUT')

      <div class="mb-4">
        <label class="block text-sm font-medium text-gray-700">Title</label>
        <input type="text" name="title" x-model="title"
               class="w-full mt-1 border-gray-300 rounded-lg shadow-sm focus:ring focus:ring-blue-200"/>
      </div>

      <div class="mb-4">
        <label class="block text-sm font-medium text-gray-700">Content</label>
        <textarea name="content" x-model="content"
                  class="w-full mt-1 border-gray-300 rounded-lg shadow-sm focus:ring focus:ring-blue-200"></textarea>
      </div>

      <div class="flex justify-end gap-2">
        <button type="button" @click="showModal=false"
                class="px-4 py-2 bg-gray-300 rounded-lg">Cancel</button>
        <button type="submit"
                class="px-4 py-2 bg-blue-500 text-white rounded-lg hover:bg-blue-600">Save</button>
      </div>
    </form>
  </div>
</div>




      </section>

      <section id="view-customers" class="view hidden space-y-4">
        <div class="flex items-center justify-between">
          <h2 class="text-xl font-semibold">Customers</h2>

        </div>
<div class="bg-white rounded-2xl shadow-soft overflow-hidden">
  <table class="w-full text-sm">
    <thead class="bg-slate-50 text-slate-600">
      <tr>
        <th class="text-left p-3">Username</th>
        <th class="text-left p-3">Name</th>
        <th class="text-left p-3">Email</th>
        <th class="p-3 text-right">Type</th>
      </tr>
    </thead>
    <tbody id="customersTbody">
      @foreach($users as $user)
        <tr class="border-b hover:bg-gray-50">
          <td class="px-4 py-2">{{ $user->username }}</td>
          <td class="px-4 py-2">{{ $user->name }}</td>
          <td class="px-4 py-2">{{ $user->email }}</td>
          <td class="px-4 py-2 text-right">
            @if($user->is_admin)
              <span class="text-white bg-blue-600 px-2 py-1 rounded-full text-xs">Admin</span>
            @else
              <span class="text-white bg-gray-400 px-2 py-1 rounded-full text-xs">User</span>
            @endif
          </td>
        </tr>
      @endforeach
    </tbody>
  </table>
</div>

      </section>
    </main>
  </div>

  <!-- Product Modal -->
  <dialog id="productDialog" class="rounded-2xl w-full max-w-xl p-0">
    <form method="POST" action="{{ url('/dashboard/store') }}" enctype="multipart/form-data" id="productForm" class="bg-white rounded-2xl p-6 space-y-4">
        @csrf
      <div class="flex items-center justify-between">
        <h3 class="text-lg font-semibold" id="productDialogTitle">Add Product</h3>
        <button type="button" onclick="productDialog.close()">✖</button>
      </div>
      <input type="hidden" id="productId" />
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <label class="space-y-1">
          <span class="text-sm">Name</span>
          <input id="productTitle" name="name" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Model</span>
          <input id="productTitle" name="model" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Slug</span>
          <input id="productTitle" name="slug" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

            <div>
        <label for="category_id" class="block text-sm font-medium text-gray-700 mb-2">Choose Category</label>
        <select id="productCategory" name="category_id"
                class="block w-full rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500 p-2 border">
            <option value="">-- Select Category --</option>
            @foreach($categories as $category)
                <option value="{{ $category->id }}"
                    {{ old('category_id', $phone->category_id ?? '') == $category->id ? 'selected' : '' }}>
                    {{ $category->name }}
                </option>
            @endforeach
        </select>
    </div>



    <div>
        <label for="category_id" class="block text-sm font-medium text-gray-700 mb-2">Choose Category</label>
        <select id="productCategory" name="brand_id"
                class="block w-full rounded-md border-gray-300 shadow-sm focus:border-indigo-500 focus:ring-indigo-500 p-2 border">
            <option value="">-- Select Brand --</option>
            @foreach($brands as $brand)
                <option value="{{ $brand->id }}"
                    {{ old('category_id', $phone->brand_id ?? '') == $brand->id ? 'selected' : '' }}>
                    {{ $brand->name }}
                </option>
            @endforeach
        </select>
    </div>

        <label class="space-y-1">
          <span class="text-sm">Price</span>
          <input id="productPrice" name="price" type="number" min="0" step="0.01" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>
        <label class="space-y-1">
          <span class="text-sm">Stock</span>
          <input id="productStock" type="number" name="stock" min="0" step="1" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Display</span>
          <input id="productTitle" name="display" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Resolution</span>
          <input id="productTitle" name="resolution" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">OS</span>
          <input id="productTitle" name="os" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Chipset</span>
          <input id="productTitle" name="chipset" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Main Camera</span>
          <input id="productTitle" name="main_camera" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Selfie Camera</span>
          <input id="productTitle" name="selfie_camera" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Features</span>
          <input id="productTitle" name="features" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Battery</span>
          <input id="productTitle" name="battery" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Charging</span>
          <input id="productTitle" name="charging" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Charging Port</span>
          <input id="productTitle" name="charging_port" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Weight</span>
          <input id="productTitle" name="weight" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Dimensions</span>
          <input id="productTitle" name="dimensions" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>

        <label class="space-y-1">
          <span class="text-sm">Description</span>
          <textarea name="description" id="productTitle" cols="25" rows="4"></textarea>
        </label>

        <div class="grid grid-cols-2 gap-3 mb-6 text-black">
            @foreach($storages as $storage)
                <label class="flex items-center space-x-2">
    <input type="checkbox"
           name="storages[]"
           value="{{ $storage->id }}"
           class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500">
    <span class="text-black text-sm flex-1">{{ $storage->name }}</span>
</label>

            @endforeach
        </div>


        <label class="md:col-span-2 space-y-1">
          <span class="text-sm">Image URL (optional)</span>
          <input id="productImage" name="thumbnail" type="file" placeholder="https://" class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
        </label>
      </div>
      <div class="flex justify-end gap-2 pt-2">
        <button type="button" class="px-3 py-2 rounded-xl border" onclick="productDialog.close()">Cancel</button>
        <button  type="submit" class="px-3 py-2 rounded-xl bg-slate-900 text-white">Save</button>
      </div>
    </form>
  </dialog>

  <!-- Order Modal -->
  <dialog id="orderDialog" class="rounded-2xl w-full max-w-2xl p-0">
    <form method="dialog" id="orderForm" class="bg-white rounded-2xl p-6 space-y-4">
      <div class="flex items-center justify-between">
        <h3 class="text-lg font-semibold">New Order</h3>
        <button type="button" onclick="orderDialog.close()">✖</button>
      </div>
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-4">
        <label class="space-y-1 lg:col-span-1">
          <span class="text-sm">Customer</span>
          <select id="orderCustomer" class="w-full border border-slate-200 rounded-xl px-3 py-2"></select>
        </label>
        <div class="lg:col-span-2 space-y-2">
          <div class="flex items-center justify-between">
            <span class="text-sm font-medium">Items</span>
            <button type="button" id="addOrderItemBtn" class="text-sm px-2 py-1 rounded-lg bg-slate-900 text-white">+ Add Item</button>
          </div>
          <div id="orderItems" class="space-y-2"></div>
        </div>
      </div>
      <div class="flex items-center justify-between">
        <div class="text-sm text-slate-600">Total</div>
        <div id="orderTotal" class="text-lg font-semibold">$0.00</div>
      </div>
      <div class="flex justify-end gap-2 pt-2">
        <button type="button" class="px-3 py-2 rounded-xl border" onclick="orderDialog.close()">Cancel</button>
        <button id="saveOrderBtn" class="px-3 py-2 rounded-xl bg-slate-900 text-white">Create Order</button>
      </div>
    </form>
  </dialog>

  <!-- Customer Modal -->
  <dialog id="customerDialog" class="rounded-2xl w-full max-w-lg p-0">
    <form method="dialog" id="customerForm" class="bg-white rounded-2xl p-6 space-y-4">
      <div class="flex items-center justify-between">
        <h3 class="text-lg font-semibold" id="customerDialogTitle">Add Customer</h3>
        <button type="button" onclick="customerDialog.close()">✖</button>
      </div>
      <input type="hidden" id="customerId" />
      <label class="space-y-1">
        <span class="text-sm">Name</span>
        <input id="customerName" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
      </label>
      <label class="space-y-1">
        <span class="text-sm">Email</span>
        <input id="customerEmail" type="email" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
      </label>
      <label class="space-y-1">
        <span class="text-sm">Phone</span>
        <input id="customerPhone" type="tel" class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
      </label>
      <div class="flex justify-end gap-2 pt-2">
        <button type="button" class="px-3 py-2 rounded-xl border" onclick="customerDialog.close()">Cancel</button>
        <button id="saveCustomerBtn" class="px-3 py-2 rounded-xl bg-slate-900 text-white">Save</button>
      </div>
    </form>
  </dialog>

    <dialog id="blogDialog" class="rounded-2xl w-full max-w-lg p-0">
    <form method="dialog" id="customerForm" class="bg-white rounded-2xl p-6 space-y-4">
      <div class="flex items-center justify-between">
        <h3 class="text-lg font-semibold" id="customerDialogTitle">Add Customer</h3>
        <button type="button" onclick="customerDialog.close()">✖</button>
      </div>
      <input type="hidden" id="customerId" />
      <label class="space-y-1">
        <span class="text-sm">Name</span>
        <input id="customerName" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
      </label>
      <label class="space-y-1">
        <span class="text-sm">Email</span>
        <input id="customerEmail" type="email" required class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
      </label>
      <label class="space-y-1">
        <span class="text-sm">Phone</span>
        <input id="customerPhone" type="tel" class="w-full border border-slate-200 rounded-xl px-3 py-2"/>
      </label>
      <div class="flex justify-end gap-2 pt-2">
        <button type="button" class="px-3 py-2 rounded-xl border" onclick="customerDialog.close()">Cancel</button>
        <button id="saveCustomerBtn" class="px-3 py-2 rounded-xl bg-slate-900 text-white">Save</button>
      </div>
    </form>
  </dialog>



  <script>

    /**
     * UI helpers
     */
    function fmtCurrency(n){ return `$${Number(n).toFixed(2)}`; }
    function byId(id){ return document.getElementById(id); }
    function qs(sel, el=document){ return el.querySelector(sel); }
    function qsa(sel, el=document){ return Array.from(el.querySelectorAll(sel)); }

    function setActiveView(name){
      qsa('.view').forEach(v=>v.classList.add('hidden'));
      byId(`view-${name}`).classList.remove('hidden');
      qs('h1').textContent = name[0].toUpperCase()+name.slice(1);
      qsa('.nav-btn').forEach(b=>b.classList.toggle('active', b.dataset.nav===name));
    }

    /**
     * Render functions
     */
    async function renderProducts(filterText=''){
      const products = await idb.getAll('products');
      const tbody = byId('productsTbody');
      tbody.innerHTML = '';
      const f = filterText.toLowerCase();
      for (const p of products.filter(p=>p.title.toLowerCase().includes(f) || p.category.toLowerCase().includes(f))){
        const tr = document.createElement('tr');
        tr.className = 'border-t';
        tr.innerHTML = `
          <td class="p-3">
            <div class="flex items-center gap-3">
              <img src="${p.image||'https://via.placeholder.com/48x48'}" class="w-12 h-12 rounded-xl object-cover border"/>
              <div>
                <div class="font-medium">${p.title}</div>
                <div class="text-xs text-slate-500">#${p.id}</div>
              </div>
            </div>
          </td>
          <td class="p-3">${p.category}</td>
          <td class="p-3 text-right">${fmtCurrency(p.price)}</td>
          <td class="p-3 text-right">${p.stock}</td>
          <td class="p-3">
            <div class="flex justify-end gap-2">
              <button class="px-2 py-1 rounded-lg border" data-edit="${p.id}">Edit</button>
              <button class="px-2 py-1 rounded-lg border text-red-600" data-del="${p.id}">Delete</button>
            </div>
          </td>`;
        tbody.appendChild(tr);
      }
      tbody.addEventListener('click', async (e)=>{
        const id = Number(e.target.dataset.edit || e.target.dataset.del);
        if (!id) return;
        if (e.target.dataset.edit){
          const p = await idb.get('products', id);
          byId('productId').value = p.id;
          byId('productTitle').value = p.title;
          byId('productCategory').value = p.category;
          byId('productPrice').value = p.price;
          byId('productStock').value = p.stock;
          byId('productImage').value = p.image||'';
          byId('productDialogTitle').textContent = 'Edit Product';
          productDialog.showModal();
        }
        if (e.target.dataset.del){
          if (confirm('Delete this product?')){
            await idb.delete('products', id);
            renderProducts(byId('productSearch').value);
            renderDashboard();
          }
        }
      }, { once: true });
    }

    async function renderOrders(){
      const [orders, customers] = await Promise.all([idb.getAll('orders'), idb.getAll('customers')]);
      const customerById = Object.fromEntries(customers.map(c=>[c.id, c]));
      const tbody = byId('ordersTbody');
      tbody.innerHTML = '';
      for (const o of orders.sort((a,b)=>b.createdAt-a.createdAt)){
        const tr = document.createElement('tr');
        const itemsText = o.items.map(i=>`#${i.productId}×${i.qty}`).join(', ');
        tr.className = 'border-t';
        tr.innerHTML = `
          <td class="p-3">${o.number||o.id}</td>
          <td class="p-3">${customerById[o.customerId]?.name||'—'}</td>
          <td class="p-3">${itemsText}</td>
          <td class="p-3 text-right">${fmtCurrency(o.total)}</td>
          <td class="p-3">${new Date(o.createdAt).toLocaleDateString()}</td>
          <td class="p-3 text-right"><button class="px-2 py-1 rounded-lg border text-red-600" data-del="${o.id}">Delete</button></td>`;
        tbody.appendChild(tr);
      }
      tbody.addEventListener('click', async (e)=>{
        const id = Number(e.target.dataset.del);
        if (!id) return;
        if (confirm('Delete this order?')){
          await idb.delete('orders', id);
          renderOrders();
          renderDashboard();
        }
      }, { once: true });
    }

    async function renderCustomers(){
      const customers = await idb.getAll('customers');
      const tbody = byId('customersTbody');
      tbody.innerHTML = '';
      for (const c of customers){
        const tr = document.createElement('tr');
        tr.className = 'border-t';
        tr.innerHTML = `
          <td class="p-3">${c.name}</td>
          <td class="p-3">${c.email}</td>
          <td class="p-3">${c.phone||'—'}</td>
          <td class="p-3 text-right">
            <button class="px-2 py-1 rounded-lg border" data-edit="${c.id}">Edit</button>
            <button class="px-2 py-1 rounded-lg border text-red-600" data-del="${c.id}">Delete</button>
          </td>`;
        tbody.appendChild(tr);
      }
      tbody.addEventListener('click', async (e)=>{
        const id = Number(e.target.dataset.edit || e.target.dataset.del);
        if (!id) return;
        if (e.target.dataset.edit){
          const c = await idb.get('customers', id);
          byId('customerId').value = c.id;
          byId('customerName').value = c.name;
          byId('customerEmail').value = c.email;
          byId('customerPhone').value = c.phone||'';
          byId('customerDialogTitle').textContent = 'Edit Customer';
          customerDialog.showModal();
        }
        if (e.target.dataset.del){
          if (confirm('Delete this customer?')){
            await idb.delete('customers', id);
            renderCustomers();
            renderDashboard();
          }
        }
      }, { once: true });
    }

    let salesChart;
    async function renderDashboard(){
      const [orders, customers] = await Promise.all([idb.getAll('orders'), idb.getAll('customers')]);
      // KPIs
      const last30 = Date.now() - 1000*60*60*24*30;
      const recentOrders = orders.filter(o=>o.createdAt>=last30);
      const revenue = recentOrders.reduce((s,o)=>s+Number(o.total), 0);
      const aov = recentOrders.length ? revenue/recentOrders.length : 0;
      byId('kpi-revenue').textContent = fmtCurrency(revenue);
      byId('kpi-orders').textContent = recentOrders.length;
      byId('kpi-customers').textContent = customers.length;
      byId('kpi-aov').textContent = fmtCurrency(aov);

      // Recent orders list
      const ul = byId('recentOrders');
      ul.innerHTML = '';
      for (const o of orders.sort((a,b)=>b.createdAt-a.createdAt).slice(0,5)){
        const li = document.createElement('li');
        li.innerHTML = `<div class="flex items-center justify-between"><div>#${o.number||o.id}</div><div class="text-slate-600">${fmtCurrency(o.total)}</div></div>`;
        ul.appendChild(li);
      }

      // Chart last 7 days
      const days = [...Array(7)].map((_,i)=>{
        const d = new Date();
        d.setDate(d.getDate() - (6-i));
        d.setHours(0,0,0,0);
        return d;
      });
      const sales = days.map(d=>{
        const next = new Date(d); next.setDate(d.getDate()+1);
        return orders.filter(o=>o.createdAt>=d.getTime() && o.createdAt<next.getTime())
          .reduce((s,o)=>s+Number(o.total),0);
      });
      const ctx = byId('salesChart').getContext('2d');
      if (salesChart) salesChart.destroy();
      salesChart = new Chart(ctx, {
        type: 'line',
        data: {
          labels: days.map(d=>d.toLocaleDateString()),
          datasets: [{ label: 'Revenue', data: sales, tension: .35, fill: true }]
        },
        options: { responsive: true, plugins: { legend: { display: false } }, scales: { y: { beginAtZero: true } } }
      });
    }

    /**
     * Forms handlers
     */
    function resetProductForm(){
      byId('productId').value = '';
      byId('productTitle').value = '';
      byId('productCategory').value = '';
      byId('productPrice').value = '';
      byId('productStock').value = '';
      byId('productImage').value = '';
      byId('productDialogTitle').textContent = 'Add Product';
    }

    // byId('saveProductBtn').addEventListener('click', async (e)=>{
    //   e.preventDefault();
    //   const id = Number(byId('productId').value) || undefined;
    //   const p = {
    //     id,
    //     title: byId('productTitle').value.trim(),
    //     category: byId('productCategory').value.trim(),
    //     price: Number(byId('productPrice').value),
    //     stock: Number(byId('productStock').value),
    //     image: byId('productImage').value.trim()
    //   };
    //   if (!p.title || !p.category) return alert('Please complete the form.');
    //   await idb.put('products', p);
    //   productDialog.close();
    //   resetProductForm();
    //   renderProducts(byId('productSearch').value);
    //   renderDashboard();
    // });

    byId('saveCustomerBtn').addEventListener('click', async (e)=>{
      e.preventDefault();
      const id = Number(byId('customerId').value) || undefined;
      const c = {
        id,
        name: byId('customerName').value.trim(),
        email: byId('customerEmail').value.trim(),
        phone: byId('customerPhone').value.trim()
      };
      if (!c.name || !c.email) return alert('Please complete the form.');
      await idb.put('customers', c);
      customerDialog.close();
      byId('customerId').value = '';
      renderCustomers();
      renderDashboard();
    });

    function makeOrderItemRow(products){
      const div = document.createElement('div');
      div.className = 'grid grid-cols-12 gap-2';
      div.innerHTML = `
        <select class="col-span-7 border border-slate-200 rounded-xl px-3 py-2">${products.map(p=>`<option value="${p.id}" data-price="${p.price}">${p.title} (${fmtCurrency(p.price)})</option>`).join('')}</select>
        <input type="number" value="1" min="1" class="col-span-3 border border-slate-200 rounded-xl px-3 py-2"/>
        <button type="button" class="col-span-2 rounded-xl border">Remove</button>
      `;
      div.querySelector('button').addEventListener('click', ()=>{ div.remove(); updateOrderTotal(); });
      div.querySelector('select').addEventListener('change', updateOrderTotal);
      div.querySelector('input').addEventListener('input', updateOrderTotal);
      return div;
    }

    async function openOrderDialog(){
      const [products, customers] = await Promise.all([idb.getAll('products'), idb.getAll('customers')]);
      const sel = byId('orderCustomer');
      sel.innerHTML = customers.map(c=>`<option value="${c.id}">${c.name}</option>`).join('');
      const container = byId('orderItems');
      container.innerHTML = '';
      container.appendChild(makeOrderItemRow(products));
      addOrderItemBtn.onclick = ()=> container.appendChild(makeOrderItemRow(products));
      orderDialog.showModal();
      updateOrderTotal();
    }

    function updateOrderTotal(){
      const items = qsa('#orderItems .grid');
      let total = 0;
      for (const row of items){
        const sel = row.querySelector('select');
        const qty = Number(row.querySelector('input').value||0);
        const price = Number(sel.selectedOptions[0].dataset.price||0);
        total += qty * price;
      }
      byId('orderTotal').textContent = fmtCurrency(total);
    }

    byId('saveOrderBtn').addEventListener('click', async (e)=>{
      e.preventDefault();
      const items = qsa('#orderItems .grid').map(row=>{
        const sel = row.querySelector('select');
        const qty = Number(row.querySelector('input').value||0);
        return { productId: Number(sel.value), qty, price: Number(sel.selectedOptions[0].dataset.price) };
      }).filter(i=>i.qty>0);
      if (!items.length) return alert('Add at least one item.');
      const total = items.reduce((s,i)=>s+i.qty*i.price,0);
      const order = {
        number: String(Math.floor(Math.random()*9000+1000)),
        customerId: Number(byId('orderCustomer').value),
        items,
        total,
        createdAt: Date.now()
      };
      await idb.add('orders', order);
      orderDialog.close();
      renderOrders();
      renderDashboard();
    });

    /**
     * Global events
     */
    qsa('.nav-btn').forEach(btn=>btn.addEventListener('click', (e)=>{
      const view = e.currentTarget.dataset.nav;
      setActiveView(view);
      if (view==='products') renderProducts(byId('productSearch').value);
      if (view==='orders') renderOrders();
      if (view==='customers') renderCustomers();
    }));

    byId('addProductBtn').addEventListener('click', ()=>{ resetProductForm(); productDialog.showModal(); });
    byId('newOrderBtn').addEventListener('click', openOrderDialog);
    byId('addBlogBtn').addEventListener('click', ()=>{ blogDialog.showModal(); });
    byId('addCustomerBtn').addEventListener('click', ()=>{ byId('customerDialogTitle').textContent='Add Customer'; byId('customerId').value=''; customerDialog.showModal(); });

    byId('productSearch').addEventListener('input', (e)=>renderProducts(e.target.value));
    byId('globalSearch').addEventListener('input', async (e)=>{
      const q = e.target.value.toLowerCase();
      const [products, orders, customers] = await Promise.all([
        idb.getAll('products'), idb.getAll('orders'), idb.getAll('customers')
      ]);
      // Simple global search: switch to most relevant view
      if (products.some(p=>p.title.toLowerCase().includes(q))) {
        setActiveView('products');
        byId('productSearch').value = e.target.value; renderProducts(q);
      } else if (orders.some(o=>String(o.number).includes(q))) {
        setActiveView('orders'); renderOrders();
      } else if (customers.some(c=>c.name.toLowerCase().includes(q))) {
        setActiveView('customers'); renderCustomers();
      }
    });

    byId('seedBtn').addEventListener('click', async ()=>{ if(confirm('Reseed demo data? This will clear current data.')){ indexedDB.deleteDatabase(DB_NAME); await openDB(); await seedIfEmpty(); renderAll(); }});

    byId('exportBtn').addEventListener('click', async ()=>{
      const data = {
        products: await idb.getAll('products'),
        orders: await idb.getAll('orders'),
        customers: await idb.getAll('customers')
      };
      const blob = new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url; a.download = 'miniShop-export.json'; a.click();
      URL.revokeObjectURL(url);
    });

    async function renderAll(){
      renderDashboard();
      if (!byId('view-products').classList.contains('hidden')) renderProducts(byId('productSearch').value);
      if (!byId('view-orders').classList.contains('hidden')) renderOrders();
      if (!byId('view-customers').classList.contains('hidden')) renderCustomers();
    }

    // Init
    (async function(){
      await openDB();
      await seedIfEmpty();
      renderAll();
    })();

      function openEditModal(id, title, content) {
    const modal = document.querySelector('[x-data]');
    modal.__x.$data.showModal = true;
    modal.__x.$data.blogId = id;
    modal.__x.$data.title = title;
    modal.__x.$data.content = content;
  }

    // blogs js
  </script>
<script src="https://unpkg.com/flowbite@1.6.5/dist/flowbite.js"></script>

</body>
</html>
