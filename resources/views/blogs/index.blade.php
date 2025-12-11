<x-layout>
    <x-navbar />

    <div class="flex min-h-screen bg-white text-white">
        <!-- Sidebar -->
        <aside class="w-1/5 bg-white p-4 rounded shadow sidebar-menu-category-list">
            <h2 class="text-lg font-semibold mb-3 text-black">Brands</h2>
            <ul class="space-y-2">
                @foreach($brands as $brand)
                    <li class="menu-title-flex w-full text-black">
                        <a href="{{ route('blogs.index', ['brand' => $brand->id]) }}"
                           class="menu-title w-full block px-3 py-2 rounded bg-gray-200 hover:bg-blue-600 hover:text-white transition">
                            {{ $brand->name }}
                        </a>
                    </li>
                @endforeach
                <li>
                    <a href="{{ route('blogs.index') }}"
                       class="block px-3 py-2 rounded bg-red-500 text-white hover:bg-red-600 transition">
                        Clear Filter
                    </a>
                </li>
            </ul>
        </aside>

        <!-- Blog Cards -->
        <main class="flex-1 p-6 max-w-7xl mx-auto">
            @if(!empty($search))
                <h2 class="text-lg font-semibold mb-6 text-black">
                    Search results for: <span class="text-blue-600">"{{ $search }}"</span>
                </h2>
            @endif

            @if($blogs->count())
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
                    @foreach($blogs as $blog)
                        <article class="group bg-white rounded-xl shadow hover:shadow-xl overflow-hidden transition flex flex-col min-h-[320px]">

                            <!-- Image wrapper -->
                            <a href="{{ route('blogs.show', $blog->slug) }}"
                               class="relative w-full h-40 bg-gray-100 flex items-center justify-center overflow-hidden">
                                <img class="max-h-full max-w-full object-contain transition-transform duration-300 group-hover:scale-105"
                                     src="{{ asset('storage/' . $blog->thumbnail) }}"
                                     alt="{{ $blog->title }}">
                            </a>

                            <!-- Content -->
                            <div class="p-4 flex flex-col flex-1 text-center">
                                <h2 class="text-gray-900 text-base font-semibold mb-2 group-hover:text-blue-600 transition">
                                    {{ \Illuminate\Support\Str::limit($blog->title, 60) }}
                                </h2>

                                <p class="text-gray-600 text-sm mb-4 line-clamp-3">
                                    {{ \Illuminate\Support\Str::limit(strip_tags($blog->body), 120) }}
                                </p>

                                <!-- Read More -->
                                <div class="mt-auto">
                                    <a href="{{ route('blogs.show', $blog->slug) }}"
                                       class="inline-block bg-blue-600 text-white text-xs font-medium px-4 py-2 rounded-lg hover:bg-blue-700 transition">
                                        Read more →
                                    </a>
                                </div>
                            </div>
                        </article>
                    @endforeach
                </div>

                <!-- Pagination -->
                <div class="mt-8">
                    {{ $blogs->withQueryString()->links() }}
                </div>
            @else
                <p class="text-gray-500 text-black">No blogs found for your search or selected brand.</p>
            @endif
        </main>
    </div>

    <!-- Optional JS for sidebar toggle -->
    <script>
        document.querySelectorAll("[data-accordion-btn]").forEach(btn => {
            btn.addEventListener("click", () => {
                const addIcon = btn.querySelector(".add-icon");
                const removeIcon = btn.querySelector(".remove-icon");
                addIcon.classList.toggle("hidden");
                removeIcon.classList.toggle("hidden");
            });
        });
    </script>

</x-layout>
