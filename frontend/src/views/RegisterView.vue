<template>
  <div class="min-h-screen flex items-center justify-center bg-gray-100 py-12 px-4 sm:px-6 lg:px-8">
    <div class="max-w-md w-full space-y-8 bg-white p-8 rounded-lg shadow-md">
      <div>
        <h2 class="text-center text-3xl font-extrabold text-gray-900">Create your account</h2>
      </div>
      <form class="mt-8 space-y-6" @submit.prevent="handleRegister">
        <div class="rounded-md shadow-sm space-y-4">
          <div>
            <label class="block text-gray-700 font-medium mb-1">Full Name</label>
            <input v-model="form.name" type="text" required class="appearance-none rounded relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 sm:text-sm" placeholder="Full Name">
          </div>
          
          <div>
            <label class="block text-gray-700 font-medium mb-1">Username</label>
            <input v-model="form.username" type="text" required class="appearance-none rounded relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 sm:text-sm" placeholder="Username">
          </div>

          <div>
            <label class="block text-gray-700 font-medium mb-1">Email address</label>
            <input v-model="form.email" type="email" required class="appearance-none rounded relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 sm:text-sm" placeholder="Email address">
          </div>

          <div>
            <label class="block text-gray-700 font-medium mb-1">Password</label>
            <input v-model="form.password" type="password" required class="appearance-none rounded relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 sm:text-sm" placeholder="Password">
          </div>

          <div>
            <label class="block text-gray-700 font-medium mb-1">Confirm Password</label>
            <input v-model="form.password_confirmation" type="password" required class="appearance-none rounded relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-indigo-500 focus:border-indigo-500 sm:text-sm" placeholder="Confirm Password">
          </div>

          <div>
            <label class="block text-gray-700 font-medium mb-1">Profile Picture (Optional)</label>
            <input type="file" @change="e => form.profile_picture = e.target.files[0]" class="block w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-sm file:font-semibold file:bg-indigo-50 file:text-indigo-700 hover:file:bg-indigo-100" />
          </div>
        </div>

        <div>
          <button :disabled="loading" type="submit" class="group relative w-full flex justify-center py-2 px-4 border border-transparent text-sm font-medium rounded-md text-white bg-indigo-600 hover:bg-indigo-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 disabled:bg-gray-400">
            {{ loading ? 'Registering...' : 'Register' }}
          </button>
        </div>

        <div v-if="errors" class="mt-4 p-3 bg-red-100 border border-red-400 text-red-700 rounded text-sm">
          <ul class="list-disc list-inside">
            <li v-for="(errorList, field) in errors" :key="field">
              {{ errorList[0] }}
            </li>
          </ul>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import axios from '../axios';
import { useRouter } from 'vue-router';

const router = useRouter();
const loading = ref(false);
const errors = ref(null);

const form = ref({
  name: '',
  username: '',
  email: '',
  password: '',
  password_confirmation: '',
  profile_picture: null
});

const handleRegister = async () => {
  loading.value = true;
  errors.value = null;
  
  const fd = new FormData();
  fd.append('name', form.value.name);
  fd.append('username', form.value.username);
  fd.append('email', form.value.email);
  fd.append('password', form.value.password);
  fd.append('password_confirmation', form.value.password_confirmation); 
  
  if (form.value.profile_picture) {
    fd.append('profile_picture', form.value.profile_picture);
  }

  try {
    const response = await axios.post('/register', fd);
    console.log('Registered:', response.data);
    router.push({ name: 'login' });
  } catch (err) {
    if (err.response && err.response.status === 422) {
      errors.value = err.response.data.errors;
    } else {
      errors.value = { general: ['Registration failed. Please try again.'] };
    }
  } finally {
    loading.value = false;
  }
};
</script>