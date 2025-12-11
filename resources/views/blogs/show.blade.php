<x-layout>
    <x-navbar />
<div class="max-w-5xl mx-auto px-6 py-10">
    <!-- Blog Header -->
    <div class="mb-8">
        <h1 class="text-3xl md:text-4xl font-bold text-gray-900 leading-tight">
            {{ $blog->title }}
        </h1>
        <div class="flex items-center text-sm text-gray-500 mt-3 space-x-4">
            <span>By <span class="font-semibold text-gray-700">{{ $blog->author->name ?? 'Admin' }}</span></span>
            <span>•</span>
            <span>{{ $blog->created_at->format('M d, Y') }}</span>
            <span>•</span>
            <span class="bg-blue-100 text-blue-700 px-2 py-0.5 rounded-full text-xs">{{ $blog->category->name ?? 'General' }}</span>
        </div>
    </div>

    <!-- Blog Thumbnail -->
    <div class="mb-8 flex justify-center">
      <img src="{{ asset('storage/' . $blog->thumbnail) }}"
           alt="{{ $blog->title }}"
           class="max-h-80 max-w-3xl w-auto object-contain rounded-xl shadow-md">
    </div>

    <!-- Blog Content -->
    <div class="prose prose-lg max-w-none text-gray-800">
        {{ $blog->content }}
    </div>

    <!-- Comment Section -->
    <div class="mt-2 bg-gray-100 p-3 rounded-lg">
        <h3 class="text-sm font-semibold text-gray-900 mb-2">Leave a Comment</h3>

        <form action="{{ route('blogs.comment', $blog->id) }}" method="POST">
            @csrf
            <textarea name="comment" required class="w-full border rounded px-2 py-1" placeholder="Your comment"></textarea>
            <button type="submit" class="bg-blue-600 text-white px-3 py-1 rounded mt-2">Submit</button>
        </form>

        <!-- Display Comments -->
        @if($blog->comments->count())
            <div class="mt-3 text-left">
                @foreach($blog->comments as $index => $comment)
                    <div class="border-b border-gray-300 mb-2 pb-1 flex justify-between items-start
                                {{ $index >= 5 ? 'hidden extra-comments' : '' }}">
                        <div>
                            <p class="text-gray-800 text-sm font-medium">{{ $comment->name }}</p>
                            <p class="text-gray-700 text-xs">{{ $comment->comment }}</p>
                        </div>

                        @if(auth()->id() == ($comment->user_id ?? null)) <!-- Only comment owner -->
                            <div class="flex space-x-2">
                                <!-- Edit button -->
                                <button onclick="document.getElementById('edit-comment-{{ $comment->id }}').classList.toggle('hidden')"
                                        class="text-blue-600 text-xs hover:underline">Edit</button>

                                <!-- Delete button -->
                                <form action="{{ route('blogs.comment.destroy', $comment->id) }}" method="POST">
                                    @csrf
                                    @method('DELETE')
                                    <button class="text-red-600 text-xs hover:underline">Delete</button>
                                </form>
                            </div>

                            <!-- Inline Edit Form -->
                            <form action="{{ route('blogs.comment.update', $comment->id) }}" method="POST"
                                  id="edit-comment-{{ $comment->id }}" class="hidden mt-2 space-y-2">
                                @csrf
                                @method('PATCH')
                                <textarea name="comment" rows="2" class="w-full border border-gray-300 rounded px-2 py-1 text-sm focus:outline-none focus:ring-1 focus:ring-blue-500">{{ $comment->comment }}</textarea>
                                <button type="submit" class="bg-blue-600 text-white text-xs font-medium px-3 py-1 rounded hover:bg-blue-700 transition">
                                    Save
                                </button>
                            </form>
                        @endif
                    </div>
                @endforeach

                <!-- See more button -->
                @if($blog->comments->count() > 5)
                    <div class="text-center mt-3">
                        <button id="see-more-btn"
                                class="text-blue-600 text-sm font-medium hover:underline">
                            See more comments
                        </button>
                    </div>
                @endif
            </div>
        @endif
    </div>

    <!-- Related Posts -->
    <div class="mt-16">
        <h3 class="text-2xl font-bold text-gray-900 mb-6">Related Articles</h3>
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            @foreach($relatedBlogs as $related)
                <a href="{{ route('blogs.show', $related->slug) }}" class="block bg-white rounded-xl shadow hover:shadow-lg transition">
                    <img src="{{ asset('storage/' . $related->thumbnail) }}"
                         alt="{{ $related->title }}"
                         class="mx-auto max-h-32 w-auto object-contain rounded-t-xl">

                    <div class="p-4">
                        <h4 class="text-lg font-semibold text-gray-800">{{ $related->title }}</h4>
                        <p class="text-sm text-gray-500 mt-1">{{ $related->created_at->format('M d, Y') }}</p>
                    </div>
                </a>
            @endforeach
        </div>
    </div>
</div>

<!-- Script for See More -->
<script>
    document.addEventListener("DOMContentLoaded", function () {
        const btn = document.getElementById("see-more-btn");
        if (btn) {
            btn.addEventListener("click", function () {
                document.querySelectorAll(".extra-comments").forEach(el => el.classList.remove("hidden"));
                btn.style.display = "none"; // hide button after expanding
            });
        }
    });
</script>
</x-layout>
