<template>
  <div class="min-h-[80vh] flex items-center justify-center px-4">
    <div class="max-w-md w-full bg-white rounded-3xl shadow-xl border border-gray-100 p-8 text-center">
      <h2 class="text-2xl font-bold mb-4 text-gray-900">Forgot Password?</h2>
      <p class="text-gray-500 mb-8">Enter your email address to reset your password.</p>
      <form @submit.prevent="handleCheckEmail" class="space-y-5">
        <input type="email" v-model="email" placeholder="Enter your email" required 
          class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-indigo-500 outline-none transition">
        <button type="submit" :disabled="loading" class="w-full bg-indigo-600 text-white py-3 rounded-xl font-bold hover:bg-indigo-700 transition shadow-lg">
          {{ loading ? 'Verifying...' : 'Next Step' }}
        </button>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import axios from '../axios';

const email = ref('');
const loading = ref(false);
const router = useRouter();

const handleCheckEmail = async () => {
  loading.value = true;
  try {
    await axios.post('/check-email', { email: email.value });
    router.push({ name: 'reset-password', query: { email: email.value } });
  } catch (err) {
    alert(err.response?.data?.message || 'An error occurred. Please try again.');
  } finally {
    loading.value = false;
  }
};
</script>
