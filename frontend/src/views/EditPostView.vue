<template>
  <div class="max-w-2xl mx-auto bg-white p-8 rounded-xl shadow-md mt-10">
    <h2 class="text-2xl font-bold mb-6 text-gray-800">Edit Post</h2>
    
    <div v-if="fetching" class="text-center py-10 italic text-gray-500">Loading post data...</div>

    <form v-else @submit.prevent="updatePost" class="space-y-4">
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

      <div v-if="currentImage" class="mb-2">
        <p class="text-sm text-gray-500 mb-1">Current Image:</p>
        <img :src="`http://localhost:8000/storage/${currentImage}`" class="w-32 h-20 object-cover rounded border">
      </div>

      <div>
        <label class="block font-medium text-gray-700">Change Image (Optional)</label>
        <input type="file" @change="e => form.image = e.target.files[0]" class="block w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-lg file:border-0 file:bg-indigo-50 file:text-indigo-700">
      </div>

      <div class="flex items-center space-x-4">
        <label class="font-medium text-gray-700">Visibility:</label>
        <select v-model="form.visibility" class="border rounded px-3 py-1">
          <option value="public">Public</option>
          <option value="private">Private</option>
        </select>
      </div>

      <div class="flex space-x-4">
        <button :disabled="loading" type="submit" class="flex-1 bg-indigo-600 text-white py-2 rounded-lg font-bold hover:bg-indigo-700 transition disabled:bg-gray-400">
          {{ loading ? 'Updating...' : 'Update Post' }}
        </button>
        <button type="button" @click="router.push('/dashboard')" class="px-6 py-2 border rounded-lg hover:bg-gray-50">Cancel</button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import axios from '../axios';

const route = useRoute();
const router = useRouter();
const loading = ref(false);
const fetching = ref(true);
const currentImage = ref(null);

const form = ref({
  title: '',
  content: '',
  tags: '',
  image: null,
  visibility: 'public'
});

const fetchPostData = async () => {
  try {
    const response = await axios.get(`/posts/${route.params.id}`);
    const post = response.data;
    form.value.title = post.title;
    form.value.content = post.content;
    form.value.visibility = post.visibility;
    currentImage.value = post.image;
    form.value.tags = post.tags.map(t => t.name).join(', ');
  } catch (error) {
    alert('Failed to load post data');
    router.push('/dashboard');
  } finally {
    fetching.value = false;
  }
};

const updatePost = async () => {
  loading.value = true;
  const fd = new FormData();
  fd.append('title', form.value.title);
  fd.append('content', form.value.content);
  fd.append('visibility', form.value.visibility);
  
  // Tag handling
  if (form.value.tags) {
    const tagsArray = form.value.tags.split(',').map(tag => tag.trim()).filter(t => t !== "");
    tagsArray.forEach(tag => fd.append('tags[]', tag));
  }

  if (form.value.image) {
    fd.append('image', form.value.image);
  }

  try {
    await axios.post(`/posts/${route.params.id}`, fd); 
    router.push('/dashboard');
  } catch (error) {
    console.error(error);
    alert('Failed to update post.');
  } finally {
    loading.value = false;
  }
};

onMounted(fetchPostData);
</script>