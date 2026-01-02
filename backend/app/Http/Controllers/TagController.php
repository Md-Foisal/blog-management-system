<?php

namespace App\Http\Controllers;

use App\Models\Tag;
use Illuminate\Http\Request;

class TagController extends Controller
{
    public function index()
    {
        $tags = Tag::withCount('posts')
            ->orderBy('posts_count', 'desc')
            ->orderBy('name', 'asc')
            ->get();

        return response()->json($tags);
    }

    public function show(string $id)
    {
        $tag = Tag::with(['posts.user', 'posts.tags'])
            ->withCount('posts')
            ->findOrFail($id);

        return response()->json($tag);
    }
}
