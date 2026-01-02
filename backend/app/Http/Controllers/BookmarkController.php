<?php

namespace App\Http\Controllers;

use App\Models\Bookmark;
use App\Models\Post;
use Illuminate\Http\Request;

class BookmarkController extends Controller
{
    public function toggle(Request $request, string $postId)
    {
        $post = Post::findOrFail($postId);

        // Check visibility - users can only bookmark posts they can see
        if ($post->visibility === 'private' && $post->user_id !== $request->user()->id) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 403);
        }

        $bookmark = Bookmark::where('post_id', $postId)
            ->where('user_id', $request->user()->id)
            ->first();

        if ($bookmark) {
            $bookmark->delete();
            $bookmarked = false;
        } else {
            Bookmark::create([
                'post_id' => $postId,
                'user_id' => $request->user()->id,
            ]);
            $bookmarked = true;
        }

        return response()->json([
            'message' => $bookmarked ? 'Post bookmarked' : 'Post unbookmarked',
            'bookmarked' => $bookmarked
        ]);
    }

    public function index(Request $request)
    {
        $bookmarks = Bookmark::with(['post.user', 'post.tags'])
            ->where('user_id', $request->user()->id)
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($bookmarks);
    }

    public function check(Request $request, string $postId)
    {
        $bookmarked = Bookmark::where('post_id', $postId)
            ->where('user_id', $request->user()->id)
            ->exists();

        return response()->json([
            'bookmarked' => $bookmarked
        ]);
    }
}
