<template>
  <div class="max-w-2xl mx-auto bg-white p-8 rounded-xl shadow-md mt-10">
    <h2 class="text-2xl font-bold mb-6 text-gray-800">Create New Post</h2>
    
    <form @submit.prevent="submitPost" class="space-y-4">
      <div>
        <label class="block font-medium text-gray-700">Title</label>
        <input v-model="form.title" type="text" required class="w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-indigo-500 outline-none">
      </div>

      <div>
        <label class="block font-medium text-gray-700">Content</label>
        <textarea v-model="form.content" rows="5" required class="w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-indigo-500 outline-none"></textarea>
      </div>

      <div>
        <label class="block font-medium text-gray-700">Tags (comma separated)</label>
        <input v-model="form.tags" type="text" placeholder="laravel, vue, tailwind" class="w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-indigo-500 outline-none">
      </div>

      <div>
        <label class="block font-medium text-gray-700">Image (Optional)</label>
        <input type="file" @change="e => form.image = e.target.files[0]" class="block w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-lg file:border-0 file:bg-indigo-50 file:text-indigo-700">
      </div>

      <div class="flex items-center space-x-4">
        <label class="font-medium text-gray-700">Privacy:</label>
        <select v-model="form.visibility" class="border rounded px-3 py-1">
          <option value="public">Public</option>
          <option value="private">Private</option>
        </select>
      </div>

      <button :disabled="loading" type="submit" class="w-full bg-indigo-600 text-white py-2 rounded-lg font-bold hover:bg-indigo-700 transition disabled:bg-gray-400">
        {{ loading ? 'Submitting...' : 'Create Post' }}
      </button>
    </form>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import axios from '../axios';

const router = useRouter();
const loading = ref(false);
const errors = ref(null);

const form = ref({
  title: '',
  content: '',
  tags: '',
  image: null,
  visibility: 'public'
});

const submitPost = async () => {
  loading.value = true;
  errors.value = null;

  const fd = new FormData();
  fd.append('title', form.value.title);
  fd.append('content', form.value.content);
  fd.append('visibility', form.value.visibility);
 
  if (form.value.tags) {
    const tagsArray = form.value.tags.split(',').map(tag => tag.trim()).filter(tag => tag !== "");
    tagsArray.forEach(tag => {
      fd.append('tags[]', tag); 
    });
  }

  if (form.value.image) {
    fd.append('image', form.value.image);
  }

  try {
    const response = await axios.post('/posts', fd);
    console.log('Post created:', response.data);
    router.push({ name: 'dashboard' }); 
  } catch (err) {
    if (err.response && err.response.status === 422) {
      errors.value = err.response.data.errors;
    } else {
      alert('An error occurred while creating the post.');
    }
    console.error(err);
  } finally {
    loading.value = false;
  }
};
</script>