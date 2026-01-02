<?php

namespace App\Http\Controllers;

use App\Models\Post;
use App\Models\Tag;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;

class PostController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
{
    $user = auth('sanctum')->user();

    $query = Post::with(['user', 'tags', 'likes', 'bookmarks'])
        ->withCount(['likes', 'comments', 'bookmarks']);

    if (!$user) {
        $query->where('visibility', 'public');
    } else {
        $query->where(function($q) use ($user) {
            $q->where('visibility', 'public')
              ->orWhere('user_id', $user->id);
        });
    }

    $posts = $query->orderBy('created_at', 'desc')->paginate(10);

    if ($user) {
        $userId = $user->id;
        $posts->getCollection()->transform(function ($post) use ($userId) {
            $post->is_liked = $post->likes()->where('user_id', $userId)->exists();
            $post->is_bookmarked = $post->bookmarks()->where('user_id', $userId)->exists();
            return $post;
        });
    }

    return response()->json($posts);
}
    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'content' => 'required|string',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
            'visibility' => 'required|in:public,private',
            'tags' => 'nullable|array',
            'tags.*' => 'string|max:255',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => 'Validation failed',
                'errors' => $validator->errors()
            ], 422);
        }

        $postData = [
            'user_id' => $request->user()->id,
            'title' => $request->input('title'),
            'content' => $request->input('content'),
            'visibility' => $request->input('visibility'),
        ];

        if ($request->hasFile('image')) {
            $path = $request->file('image')->store('posts', 'public');
            $postData['image'] = $path;
        }

        $post = Post::create($postData);

        // Handle tags
        if ($request->has('tags') && is_array($request->tags)) {
            $tagIds = [];
            foreach ($request->tags as $tagName) {
                $tag = Tag::firstOrCreate(['name' => $tagName]);
                $tagIds[] = $tag->id;
            }
            $post->tags()->sync($tagIds);
        }

        $post->load(['user', 'tags', 'likes', 'bookmarks']);

        return response()->json([
            'message' => 'Post created successfully',
            'post' => $post
        ], 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(Request $request, string $id)
{
    $user = auth('sanctum')->user();

    $post = Post::with(['user', 'tags', 'likes', 'bookmarks', 'comments.user', 'comments.replies.user'])
        ->withCount(['likes', 'comments', 'bookmarks'])
        ->findOrFail($id);

    if ($post->visibility === 'private') {
        if (!$user || $post->user_id !== $user->id) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 403);
        }
    }

    
    if ($user) {
        $userId = $user->id;
        $post->is_liked = $post->likes()->where('user_id', $userId)->exists();
        $post->is_bookmarked = $post->bookmarks()->where('user_id', $userId)->exists();
    }

    return response()->json($post);
}
    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $post = Post::findOrFail($id);
        
        // Check if user owns the post
        if ($post->user_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        // Validate input
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'content' => 'required|string',
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:2048',
            'visibility' => 'required|in:public,private',
            'tags' => 'nullable', 
        ]);

        // Validate input
        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        // Update post fields
        $post->title = $request->input('title');
        $post->content = $request->input('content');
        $post->visibility = $request->input('visibility');

        // Handle image upload
        if ($request->hasFile('image')) {
            if ($post->image) {
                Storage::disk('public')->delete($post->image);
            }
            $path = $request->file('image')->store('posts', 'public');
            $post->image = $path;
        }

        // Save updated post
        $post->save();

        // Handle tags
        if ($request->has('tags')) {
            $tagsInput = is_array($request->tags) ? $request->tags : explode(',', $request->tags);
            $tagIds = [];
            foreach ($tagsInput as $tagName) {
                $tagName = trim($tagName);
                if (!empty($tagName)) {
                    $tag = Tag::firstOrCreate(['name' => $tagName]);
                    $tagIds[] = $tag->id;
                }
            }
            $post->tags()->sync($tagIds);
        }

        // Load relations
        $post->load(['user', 'tags', 'likes', 'bookmarks']);

        // Return response
        return response()->json([
            'message' => 'Post updated successfully',
            'post' => $post
        ]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Request $request, string $id)
    {
        $post = Post::findOrFail($id);

        // Check if user owns the post
        if ($post->user_id !== $request->user()->id) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 403);
        }

        // Delete image if exists
        if ($post->image) {
            Storage::disk('public')->delete($post->image);
        }

        $post->delete();

        return response()->json([
            'message' => 'Post deleted successfully'
        ]);
    }

    /**
     * Get user's own posts
     */
    public function myPosts(Request $request)
    {
        $posts = Post::with(['user', 'tags', 'likes', 'bookmarks'])
            ->withCount(['likes', 'comments', 'bookmarks'])
            ->where('user_id', $request->user()->id)
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($posts);
    }
}
