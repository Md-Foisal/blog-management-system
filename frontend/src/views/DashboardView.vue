<template>
  <div class="p-6 max-w-7xl mx-auto">
    <div class="bg-white rounded-xl shadow-md p-6 mb-8 flex flex-col md:flex-row items-center justify-between border border-gray-100 gap-6">
      <div class="flex items-center space-x-6">
        <div class="relative group">
          <img 
            :src="auth.user?.profile_picture || '/default-avatar.png'" 
            class="w-24 h-24 rounded-full object-cover ring-4 ring-indigo-50"
            alt="Profile"
          >
          
          <input 
            type="file" 
            ref="fileInput" 
            class="hidden" 
            accept="image/*" 
            @change="onFileSelected"
          >

          <div 
            @click="$refs.fileInput.click()"
            class="absolute inset-0 bg-black/40 rounded-full flex items-center justify-center opacity-0 group-hover:opacity-100 transition cursor-pointer"
          >
            <span class="text-white text-xs font-bold">Update</span>
          </div>
          
          <div v-if="uploading" class="absolute inset-0 bg-white/70 rounded-full flex items-center justify-center">
            <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-indigo-600"></div>
          </div>
        </div>
        
        <div>
          <h1 class="text-2xl font-bold text-gray-800">Welcome, {{ auth.user?.name }}!</h1>
          <p class="text-gray-500">@{{ auth.user?.username }}</p>
          <p class="text-sm text-indigo-600 mt-1 font-medium">{{ auth.user?.email }}</p>
        </div>
      </div>

      <div class="flex flex-wrap gap-3">
        <router-link to="/bookmarks" class="bg-amber-500 text-white px-5 py-2 rounded-lg font-medium hover:bg-amber-600 transition shadow-sm">
          View Bookmarks
        </router-link>
        <router-link to="/change-password" class="bg-gray-700 text-white px-5 py-2 rounded-lg font-medium hover:bg-gray-800 transition shadow-sm">
          Change Password
        </router-link>
        <router-link to="/create-post" class="bg-indigo-600 text-white px-5 py-2 rounded-lg font-medium hover:bg-indigo-700 transition shadow-sm">
          + New Post
        </router-link>
      </div>
    </div>

    <div class="bg-white rounded-xl shadow-md overflow-hidden border border-gray-100">
      <div class="p-6 border-b border-gray-100">
        <h2 class="text-xl font-bold text-gray-800">My Posts</h2>
      </div>
      
      <div v-if="loading" class="p-12 text-center">
        <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-indigo-600 mx-auto"></div>
        <p class="text-gray-500 mt-4 font-medium">Loading your posts...</p>
      </div>

      <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 p-6">
        <article v-for="post in myPosts" :key="post.id" class="bg-white rounded-xl border border-gray-100 shadow-sm overflow-hidden flex flex-col">
          <img 
            v-if="post.image" 
            :src="`http://localhost:8000/storage/${post.image}`" 
            class="w-full h-40 object-cover"
          >
          <div class="p-4 flex-1 flex flex-col">
            <div class="flex justify-between items-start mb-2">
              <span :class="post.visibility === 'public' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'" class="text-[10px] uppercase font-bold px-2 py-0.5 rounded">
                {{ post.visibility }}
              </span>
              <div class="flex space-x-2">
                <router-link :to="`/edit-post/${post.id}`" class="text-indigo-600 hover:text-indigo-800 font-bold text-xs uppercase tracking-wider">Edit</router-link>
                <button @click="deletePost(post.id)" class="text-red-500 hover:text-red-700 font-bold text-xs uppercase tracking-wider">Delete</button>
              </div>
            </div>
            
            <router-link :to="`/posts/${post.id}`">
                <h3 class="font-bold text-gray-900 mb-2 hover:text-indigo-600 transition cursor-pointer">{{ post.title }}</h3>
            </router-link>
            
            <p class="text-gray-600 text-sm mb-4 line-clamp-2">{{ post.content }}</p>
            
            <div class="mt-auto flex flex-wrap gap-1">
              <span v-for="tag in post.tags" :key="tag.id" class="bg-gray-50 text-indigo-600 text-[10px] px-2 py-1 rounded">#{{ tag.name }}</span>
            </div>
          </div>
        </article>
      </div>

      <div v-if="myPosts.length === 0 && !loading" class="p-20 text-center">
        <p class="text-gray-500 font-medium">You haven't created any posts yet.</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useAuthStore } from '../stores/auth';
import axios from '../axios';

const auth = useAuthStore();
const myPosts = ref([]);
const loading = ref(true);
const uploading = ref(false);
const fileInput = ref(null);

const fetchMyPosts = async () => {
  try {
    const response = await axios.get('/my-posts');
    myPosts.value = response.data.data;
  } catch (error) {
    console.error("Error fetching my posts:", error);
  } finally {
    loading.value = false;
  }
};

const onFileSelected = async (event) => {
  const file = event.target.files[0];
  if (!file) return;

  const formData = new FormData();
  formData.append('profile_picture', file);
  formData.append('_method', 'PUT');

  uploading.value = true;
  try {
    const response = await axios.post('/user/profile', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    });
    auth.user = response.data.user;
    alert('Profile picture updated!');
  } catch (error) {
    alert('Failed to upload image.');
  } finally {
    uploading.value = false;
  }
};

const deletePost = async (id) => {
  if (confirm('Are you sure you want to delete this post?')) {
    try {
      await axios.delete(`/posts/${id}`);
      myPosts.value = myPosts.value.filter(post => post.id !== id);
    } catch (error) {
      alert('Failed to delete post.');
    }
  }
};

onMounted(fetchMyPosts);
</script>