<template>
  <div class="max-w-4xl mx-auto py-8">
    <h1 class="text-3xl font-bold text-gray-900 mb-8 border-l-4 border-indigo-600 pl-4">Latest Posts</h1>

    <div v-if="loading" class="text-center py-10">
      <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-indigo-600 mx-auto"></div>
      <p class="mt-4 text-gray-500">Loading posts...</p>
    </div>

    <div v-else class="space-y-8">
      <article v-for="post in posts" :key="post.id" class="bg-white rounded-2xl shadow-sm border border-gray-100 overflow-hidden hover:shadow-md transition">
        
        <div class="p-4 pb-0"> <router-link :to="{ name: 'post-detail', params: { id: post.id } }">
    <img 
      v-if="post.image" 
      :src="`http://localhost:8000/storage/${post.image}`" 
      class="w-full h-64 object-cover rounded-xl cursor-pointer hover:opacity-90 transition shadow-sm" 
      alt="Post cover"
    >
  </router-link>
</div>

        <div class="p-6">
          <div class="flex items-center mb-4">
            <img :src="post.user?.profile_picture || '/default-avatar.png'" class="w-10 h-10 rounded-full mr-3 object-cover border border-gray-200">
            <div>
              <p class="font-semibold text-gray-800">{{ post.user?.name }}</p>
              <p class="text-xs text-gray-500">{{ new Date(post.created_at).toLocaleDateString() }}</p>
            </div>
          </div>

          <router-link :to="{ name: 'post-detail', params: { id: post.id } }">
            <h2 class="text-2xl font-bold text-gray-900 mb-2 hover:text-indigo-600 transition cursor-pointer">
              {{ post.title }}
            </h2>
          </router-link>
          <p class="text-gray-600 leading-relaxed mb-4">{{ post.content.substring(0, 200) }}...</p>

          <div class="flex flex-wrap gap-2 mb-4">
            <span v-for="tag in post.tags" :key="tag.id" class="bg-indigo-50 text-indigo-600 text-xs px-3 py-1 rounded-full font-medium">
              #{{ tag.name }}
            </span>
          </div>

          <div class="flex items-center space-x-6 pt-4 border-t border-gray-50 text-sm text-gray-500">
            <span>❤️ {{ post.likes_count || 0 }} Likes</span>
            <span>💬 {{ post.comments_count || 0 }} Comments</span>
          </div>
        </div>
      </article>

      <div v-if="posts.length === 0" class="text-center py-20 bg-white rounded-xl border-2 border-dashed border-gray-200">
        <p class="text-gray-500">No posts available at the moment.</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import axios from '../axios';

const posts = ref([]);
const loading = ref(true);

const fetchPosts = async () => {
  try {
    const response = await axios.get('/posts');
    posts.value = response.data.data; 
  } catch (error) {
    console.error("Error fetching posts:", error);
  } finally {
    loading.value = false;
  }
};

onMounted(fetchPosts);
</script>