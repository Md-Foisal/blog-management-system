<template>
  <div class="max-w-4xl mx-auto py-8 px-4">
    <h1 class="text-3xl font-bold text-gray-900 mb-8 border-l-4 border-indigo-600 pl-4">My Bookmarks</h1>

    <div v-if="loading" class="text-center py-20">
      <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-indigo-600 mx-auto"></div>
    </div>

    <div v-else-if="bookmarks.length > 0" class="grid gap-6">
      <article v-for="item in bookmarks" :key="item.id" class="bg-white p-4 rounded-xl shadow-sm border flex gap-4 items-center">
        <img v-if="item.post.image" :src="`http://localhost:8000/storage/${item.post.image}`" class="w-24 h-24 object-cover rounded-lg">
        <div class="flex-1">
          <router-link :to="`/posts/${item.post.id}`">
            <h2 class="text-xl font-bold hover:text-indigo-600">{{ item.post.title }}</h2>
          </router-link>
          <p class="text-gray-500 text-sm">By {{ item.post.user.name }}</p>
        </div>
        <button @click="removeBookmark(item.post.id)" class="text-red-500 hover:bg-red-50 p-2 rounded-full">
           <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="currentColor" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 5a2 2 0 012-2h10a2 2 0 012 2v16l-7-3.5L5 21V5z" />
          </svg>
        </button>
      </article>
    </div>

    <div v-else class="text-center py-20 bg-gray-50 rounded-2xl border-2 border-dashed">
      <p class="text-gray-500">You haven't bookmarked any posts yet.</p>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import axios from '../axios';

const bookmarks = ref([]);
const loading = ref(true);

const fetchBookmarks = async () => {
  try {
    const res = await axios.get('/my-bookmarks');
    bookmarks.value = res.data.data;
  } catch (err) { console.error(err); }
  finally { loading.value = false; }
};

const removeBookmark = async (postId) => {
  try {
    await axios.post(`/posts/${postId}/bookmark`);
    bookmarks.value = bookmarks.value.filter(item => item.post.id !== postId);
  } catch (err) { alert("Failed to remove bookmark"); }
};

onMounted(fetchBookmarks);
</script>