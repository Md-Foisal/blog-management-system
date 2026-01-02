<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Post;
use App\Models\Tag;
use App\Models\Comment;
use App\Models\Like;
use App\Models\Bookmark;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $tags = collect(['Laravel', 'VueJS', 'PHP', 'Tailwind', 'JavaScript', 'Coding', 'WebDev'])
            ->map(fn($name) => Tag::create(['name' => $name]));

        $users = collect();
        for ($i = 1; $i <= 5; $i++) {
            $users->push(User::create([
                'name' => "User $i",
                'username' => "user$i",
                'email' => "user$i@example.com",
                'password' => Hash::make('password'),
            ]));
        }

        foreach ($users as $user) {
            for ($j = 1; $j <= 5; $j++) {
                $isPrivate = ($j > 3); 

                $post = Post::create([
                    'user_id' => $user->id,
                    'title' => ($isPrivate ? "[Private] " : "") . "Amazing Blog Post $j by " . $user->name,
                    'content' => "This is a sample content for post $j. It covers various topics about modern web development. " . str_repeat("Lorem ipsum dolor sit amet. ", 5),
                    'visibility' => $isPrivate ? 'private' : 'public',
                ]);

                $post->tags()->attach($tags->random(rand(2, 3))->pluck('id'));
                foreach ($users as $otherUser) {
                    if (rand(0, 1)) {
                        Like::create(['user_id' => $otherUser->id, 'post_id' => $post->id]);
                    }

                    if (rand(0, 10) > 7) {
                        Bookmark::create(['user_id' => $otherUser->id, 'post_id' => $post->id]);
                    }

                    if (!$isPrivate && rand(0, 1)) {
                        Comment::create([
                            'user_id' => $otherUser->id,
                            'post_id' => $post->id,
                            'content' => "Great post! Thanks for sharing your thoughts.",
                        ]);
                    }
                }
            }
        }
    }
}