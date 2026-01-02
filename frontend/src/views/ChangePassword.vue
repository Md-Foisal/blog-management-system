<template>
  <div class="min-h-[80vh] flex items-center justify-center px-4">
    <div class="max-w-md w-full bg-white rounded-3xl shadow-xl border border-gray-100 p-8">
      <h2 class="text-2xl font-bold text-center mb-8 text-gray-900">Change Password</h2>
      <form @submit.prevent="handleChange" class="space-y-5">
        <div>
          <label class="block text-sm font-bold text-gray-700 mb-1">Current Password</label>
          <input type="password" v-model="form.current_password" required class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-indigo-500 outline-none transition">
        </div>
        <div>
          <label class="block text-sm font-bold text-gray-700 mb-1">New Password</label>
          <input type="password" v-model="form.password" required class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-indigo-500 outline-none transition">
        </div>
        <div>
          <label class="block text-sm font-bold text-gray-700 mb-1">Confirm New Password</label>
          <input type="password" v-model="form.password_confirmation" required class="w-full px-4 py-3 rounded-xl border border-gray-200 focus:ring-2 focus:ring-indigo-500 outline-none transition">
        </div>
        <button type="submit" :disabled="loading" class="w-full bg-indigo-600 text-white py-3 rounded-xl font-bold hover:bg-indigo-700 transition">
          {{ loading ? 'Updating...' : 'Change Password' }}
        </button>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import axios from '../axios';

const router = useRouter();
const loading = ref(false);
const form = ref({ current_password: '', password: '', password_confirmation: '' });

const handleChange = async () => {
  loading.value = true;
  try {
    await axios.post('/change-password', form.value);
    alert('Password changed successfully.');
    router.push('/dashboard');
  } catch (err) {
    alert(err.response?.data?.message || 'An error occurred. Please try again.');
  } finally {
    loading.value = false;
  }
};
</script>