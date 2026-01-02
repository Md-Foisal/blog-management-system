<?php

namespace App\Http\Controllers;

use App\Models\Like;
use App\Models\Post;
use Illuminate\Http\Request;

class LikeController extends Controller
{
    public function toggle(Request $request, string $postId)
    {
        $post = Post::findOrFail($postId);

        // Check visibility - users can only like posts they can see
        if ($post->visibility === 'private' && $post->user_id !== $request->user()->id) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 403);
        }

        $like = Like::where('post_id', $postId)
            ->where('user_id', $request->user()->id)
            ->first();

        if ($like) {
            $like->delete();
            $liked = false;
        } else {
            Like::create([
                'post_id' => $postId,
                'user_id' => $request->user()->id,
            ]);
            $liked = true;
        }

        $likesCount = Like::where('post_id', $postId)->count();

        return response()->json([
            'message' => $liked ? 'Post liked' : 'Post unliked',
            'liked' => $liked,
            'likes_count' => $likesCount
        ]);
    }

    public function check(Request $request, string $postId)
    {
        $liked = Like::where('post_id', $postId)
            ->where('user_id', $request->user()->id)
            ->exists();

        $likesCount = Like::where('post_id', $postId)->count();

        return response()->json([
            'liked' => $liked,
            'likes_count' => $likesCount
        ]);
    }
}
