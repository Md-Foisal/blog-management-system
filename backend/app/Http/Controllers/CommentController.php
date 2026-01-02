<?php

namespace App\Http\Controllers;

use App\Models\Comment;
use App\Models\Post;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class CommentController extends Controller
{
    public function store(Request $request)
{
    $validator = Validator::make($request->all(), [
        'post_id' => 'required|exists:posts,id',
        'content' => 'required|string',
        'parent_id' => 'nullable|exists:comments,id',
    ]);

    if ($validator->fails()) {
        return response()->json(['message' => 'Validation failed', 'errors' => $validator->errors()], 422);
    }

    $post = Post::findOrFail($request->post_id);
    
    $comment = Comment::create([
        'post_id' => $request->input('post_id'),
        'user_id' => $request->user()->id,
        'parent_id' => $request->input('parent_id'),
        'content' => $request->input('content'),
    ]);

    $comment->load(['user', 'replies.user']);

    return response()->json([
        'message' => 'Comment created successfully',
        'comment' => $comment
    ], 201);
}

    public function update(Request $request, string $id)
    {
        $comment = Comment::findOrFail($id);

        // Check if user owns the comment
        if ($comment->user_id !== $request->user()->id) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 403);
        }

        $validator = Validator::make($request->all(), [
            'content' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'message' => 'Validation failed',
                'errors' => $validator->errors()
            ], 422);
        }

        $comment->update([
            'content' => $request->input('content'),
        ]);

        $comment->load(['user', 'replies.user']);

        return response()->json([
            'message' => 'Comment updated successfully',
            'comment' => $comment
        ]);
    }

    public function destroy(Request $request, string $id)
    {
        $comment = Comment::findOrFail($id);

        // Check if user owns the comment
        if ($comment->user_id !== $request->user()->id) {
            return response()->json([
                'message' => 'Unauthorized'
            ], 403);
        }

        $comment->delete();

        return response()->json([
            'message' => 'Comment deleted successfully'
        ]);
    }

    public function getPostComments(Request $request, string $postId)
{
    $post = Post::findOrFail($postId);
    $user = auth('sanctum')->user(); 

    if ($post->visibility !== 'public') {
        if (!$user || $post->user_id !== $user->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }
    }

    $comments = Comment::with(['user', 'replies.user'])
        ->where('post_id', $postId)
        ->whereNull('parent_id')
        ->orderBy('created_at', 'desc')
        ->get();

    return response()->json($comments);
}
}
