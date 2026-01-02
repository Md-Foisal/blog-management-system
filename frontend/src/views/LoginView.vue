<template>
  <div class="min-h-[80vh] flex items-center justify-center px-4">
    <div class="max-w-md w-full bg-white rounded-3xl shadow-xl border border-gray-100 p-8 md:p-10">
      <div class="text-center mb-10">
        <h2 class="text-3xl font-extrabold text-gray-900">Welcome Back</h2>
        <p class="text-gray-500 mt-2 font-medium">Login to manage your blog</p>
      </div>
      
      <form @submit.prevent="handleLogin" class="space-y-6">
        <div>
          <label class="block text-sm font-bold text-gray-700 mb-2">Email Address</label>
          <input 
            type="email" 
            v-model="form.email" 
            required 
            class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-indigo-500 outline-none transition" 
            placeholder="name@example.com"
          >
        </div>

        <div>
          <label class="block text-sm font-bold text-gray-700 mb-2">Password</label>
          <input 
            type="password" 
            v-model="form.password" 
            required 
            class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-indigo-500 outline-none transition" 
            placeholder="••••••••"
          >
        </div>

        <div class="text-right">
          <router-link to="/forgot-password" class="text-sm font-semibold text-indigo-600 hover:text-indigo-800 transition">
            Forgot Password?
          </router-link>
        </div>

        <button 
          type="submit" 
          :disabled="loading" 
          class="w-full bg-indigo-600 text-white py-3 rounded-xl font-bold hover:bg-indigo-700 transition transform active:scale-95 disabled:opacity-50 shadow-lg shadow-indigo-100"
        >
          {{ loading ? 'Signing in...' : 'Sign In' }}
        </button>

        <p v-if="errorMessage" class="text-red-500 text-sm text-center font-medium bg-red-50 py-2 rounded-lg border border-red-100">
          {{ errorMessage }}
        </p>
      </form>

      <div class="mt-8 text-center pt-6 border-t border-gray-50">
        <p class="text-sm text-gray-600 font-medium">
          Don't have an account? 
          <router-link to="/register" class="text-indigo-600 font-bold hover:underline ml-1">Register Now</router-link>
        </p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useAuthStore } from '../stores/auth';
import { useRouter } from 'vue-router';

const auth = useAuthStore();
const router = useRouter();

const form = ref({
  email: '',
  password: ''
});

const loading = ref(false);
const errorMessage = ref('');

const handleLogin = async () => {
  loading.value = true;
  errorMessage.value = '';
  
  try {
    await auth.login(form.value);
    router.push({ name: 'dashboard' });
  } catch (error) {
    errorMessage.value = 'Invalid email or password. Please try again.';
    console.error(error);
  } finally {
    loading.value = false;
  }
};
</script>