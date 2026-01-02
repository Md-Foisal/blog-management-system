<template>
  <div class="min-h-screen bg-gray-50">
    <nav class="bg-white shadow-lg mb-8 sticky top-0 z-50">
      <div class="max-w-7xl mx-auto px-4">
        <div class="flex justify-between h-16">
          <div class="flex items-center">
            <router-link to="/" class="text-2xl font-bold text-indigo-600">MyBlog</router-link>
            <div class="hidden md:ml-6 md:flex md:space-x-8">
              <router-link to="/" class="text-gray-900 inline-flex items-center px-1 pt-1 border-b-2 border-transparent hover:border-indigo-500 font-medium">Home</router-link>
              <router-link v-if="auth.isAuthenticated" to="/bookmarks" class="text-gray-900 inline-flex items-center px-1 pt-1 border-b-2 border-transparent hover:border-indigo-500 font-medium">Bookmarks</router-link>
            </div>
          </div>
          
          <div class="flex items-center space-x-4">
            <template v-if="!auth.isAuthenticated">
              <router-link to="/login" class="text-gray-700 hover:text-indigo-600 px-3 py-2 rounded-md font-medium transition">Login</router-link>
              <router-link to="/register" class="bg-indigo-600 text-white px-4 py-2 rounded-md font-medium hover:bg-indigo-700 transition shadow-md">Register</router-link>
            </template>

            <template v-else>
              <router-link to="/create-post" class="hidden sm:inline-flex items-center text-indigo-600 border border-indigo-600 px-4 py-2 rounded-md font-medium hover:bg-indigo-50 transition">
                + New Post
              </router-link>
              
              <router-link to="/dashboard" class="text-gray-700 hover:text-indigo-600 px-3 py-2 rounded-md font-medium">Dashboard</router-link>
              <button @click="logout" class="bg-red-500 text-white px-4 py-2 rounded-md font-medium hover:bg-red-600 transition cursor-pointer shadow-sm">Logout</button>
            </template>
          </div>
        </div>
      </div>
    </nav>

    <main class="max-w-7xl mx-auto px-4 pb-20">
      <router-view></router-view>
    </main>
  </div>
</template>

<script setup>
import { useAuthStore } from './stores/auth';
import { useRouter } from 'vue-router';

const auth = useAuthStore();
const router = useRouter();

const logout = async () => {
  try {
    await auth.logout();
    router.push('/');
  } catch (error) {
    console.error("Logout failed:", error);
  }
};
</script>