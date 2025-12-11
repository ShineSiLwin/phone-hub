<?php

namespace App\Http\Controllers;

use App\Models\Blog;
use App\Models\Brand;
use Illuminate\Http\Request;

class BlogController extends Controller
{
public function index(Request $request)
{
    $search = $request->input('search');
    $brandId = $request->input('brand'); // get brand filter
    $brands = Brand::all();

    $blogs = \App\Models\Blog::query()
        ->when($search, function ($query, $search) {
            $query->where('title', 'like', "%{$search}%")
                  ->orWhere('content', 'like', "%{$search}%");
        })
        ->when($brandId, function ($query, $brandId) {
            $query->where('brand_id', $brandId);
        })
        ->latest()
        ->paginate(8)
        ->withQueryString(); // preserve search and brand filters in pagination links

    return view('blogs.index', compact('blogs', 'search', 'brands', 'brandId'));
}



public function store(Request $request)
{
    $validated = $request->validate([
        'title' => 'required|string|max:255',
        'slug' => 'required|string|max:255',
        'category_id' => 'required|exists:categories,id',
        'brand_id' => 'required|exists:brands,id',
        'content' => 'nullable|string',
        'thumbnail' => 'nullable|image|mimes:jpg,jpeg,png,gif|max:10240',
    ]);

    if ($request->hasFile('thumbnail')) {
        $path = $request->file('thumbnail')->store('blogs', 'public');
        $validated['thumbnail'] = $path;
    }

    $blog = Blog::create($validated);

    return redirect()->route('dashboard')
                     ->with('success', 'Blog created successfully');
}

public function show($slug){

    $blog = Blog::where('slug', $slug)->firstOrFail();
    $relatedBlogs = Blog::where('category_id', $blog->category_id)->where('id', '!=', $blog->id)->take(3)->get();

    return view('blogs.show', compact('blog', 'relatedBlogs'));
}


public function comment(Request $request, Blog $blog)
{
    $request->validate([
        'comment' => 'required|string|max:1000',
    ]);

    // Make sure user is logged in
    if (!auth()->check()) {
        return redirect()->route('login')->with('error', 'You must be logged in to comment.');
    }

    $blog->comments()->create([
        'user_id' => auth()->id(),        // REQUIRED
        'name'    => auth()->user()->name, // optional
        'comment' => $request->comment,
    ]);

    return back()->with('success', 'Comment submitted successfully!');
}




public function update(Request $request, Blog $comment)
{
    // Only owner can update
    if($comment->user_id != auth()->id()) {
        abort(403);
    }

    $request->validate([
        'comment' => 'required|string|max:1000',
    ]);

    $comment->update([
        'comment' => $request->comment
    ]);

    return back()->with('success', 'Comment updated!');
}

public function destroy(Blog $comment)
{
    // Only owner can delete
    if($comment->user_id != auth()->id()) {
        abort(403);
    }

    $comment->delete();

    return back()->with('success', 'Comment deleted!');
}





}
