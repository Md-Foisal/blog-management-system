<template>
  <div class="max-w-4xl mx-auto py-10 px-4">
    <div class="mb-6 flex justify-between items-center">
      <router-link to="/" class="inline-flex items-center text-indigo-600 hover:text-indigo-800 font-medium transition">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 mr-2" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
        </svg>
        Back to Feed
      </router-link>

      <div v-if="post && !loading" class="flex items-center space-x-4">
        <button @click="toggleLike" :class="isLiked ? 'text-red-500 bg-red-50' : 'text-gray-500 bg-gray-50'" class="flex items-center space-x-2 px-4 py-2 rounded-full transition hover:scale-105">
          <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" :fill="isLiked ? 'currentColor' : 'none'" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z" />
          </svg>
          <span class="font-bold">{{ likesCount }}</span>
        </button>

        <button @click="toggleBookmark" :class="isBookmarked ? 'text-indigo-600 bg-indigo-50' : 'text-gray-500 bg-gray-50'" class="p-2 rounded-full transition hover:scale-105">
          <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" :fill="isBookmarked ? 'currentColor' : 'none'" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 5a2 2 0 012-2h10a2 2 0 012 2v16l-7-3.5L5 21V5z" />
          </svg>
        </button>
      </div>
    </div>

    <div v-if="loading" class="text-center py-20">
      <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-indigo-600 mx-auto"></div>
      <p class="mt-4 text-gray-500 font-medium">Loading post details...</p>
    </div>

    <div v-else-if="post" class="space-y-8">
      <div class="bg-white rounded-3xl shadow-sm border border-gray-100 overflow-hidden">
        <img v-if="post.image" :src="`http://localhost:8000/storage/${post.image}`" class="w-full max-h-[500px] object-cover" alt="Post cover">
        
        <div class="p-8 md:p-12">
          <div class="flex items-center space-x-4 mb-8">
            <img :src="post.user?.profile_picture || '/default-avatar.png'" class="w-14 h-14 rounded-full object-cover border-2 border-indigo-50">
            <div>
              <h3 class="text-lg font-bold text-gray-900">{{ post.user?.name }}</h3>
              <p class="text-sm text-gray-500">{{ new Date(post.created_at).toLocaleDateString() }}</p>
            </div>
          </div>

          <h1 class="text-3xl md:text-4xl font-extrabold text-gray-900 mb-6 leading-tight">{{ post.title }}</h1>
          <div class="prose prose-indigo max-w-none text-gray-700 leading-relaxed text-lg whitespace-pre-line mb-8">{{ post.content }}</div>

          <div class="flex flex-wrap gap-2">
            <span v-for="tag in post.tags" :key="tag.id" class="bg-indigo-50 text-indigo-600 text-sm px-4 py-1.5 rounded-full font-medium">#{{ tag.name }}</span>
          </div>
        </div>
      </div>

      <div class="bg-white p-8 rounded-2xl shadow-sm border border-gray-100">
        <h3 class="text-2xl font-bold text-gray-900 mb-8">Comments ({{ comments.length }})</h3>

        <div v-if="auth.user" class="mb-10">
          <textarea v-model="newComment" class="w-full p-4 border border-gray-200 rounded-xl focus:ring-2 focus:ring-indigo-500 outline-none transition" placeholder="Write a comment..." rows="3"></textarea>
          <button @click="submitComment" class="mt-3 bg-indigo-600 text-white px-6 py-2 rounded-lg hover:bg-indigo-700 transition font-medium">Post Comment</button>
        </div>
        <p v-else class="mb-10 p-4 bg-gray-50 rounded-lg text-gray-500 italic text-center">
          Please <router-link to="/login" class="text-indigo-600 font-bold underline">login</router-link> to join the discussion.
        </p>

        <div class="space-y-6">
          <div v-for="comment in comments" :key="comment.id" class="border-b border-gray-50 pb-6 last:border-0">
            <div class="flex items-start space-x-3">
              <img :src="comment.user.profile_picture || '/default-avatar.png'" class="w-10 h-10 rounded-full object-cover">
              <div class="flex-1">
                <div class="bg-gray-50 p-4 rounded-2xl">
                  <p class="font-bold text-gray-900 text-sm">{{ comment.user.name }}</p>
                  <p class="text-gray-700 mt-1">{{ comment.content }}</p>
                </div>
                <div class="flex items-center mt-2 ml-2 space-x-4">
                  <button @click="handleReplyClick(comment.id)" class="text-xs font-semibold text-indigo-600 hover:underline">Reply</button>
                  <span class="text-xs text-gray-400">{{ new Date(comment.created_at).toLocaleDateString() }}</span>
                </div>

                <div v-if="activeReplyId === comment.id" class="mt-4 ml-6">
                  <input v-model="replyContent" class="w-full p-2 border border-gray-200 rounded-lg text-sm" placeholder="Write a reply..." @keyup.enter="submitReply(comment.id)">
                  <div class="mt-2 space-x-2">
                    <button @click="submitReply(comment.id)" class="text-xs bg-indigo-600 text-white px-3 py-1 rounded">Send</button>
                    <button @click="activeReplyId = null" class="text-xs text-gray-500">Cancel</button>
                  </div>
                </div>

                <div v-if="comment.replies && comment.replies.length" class="mt-4 ml-10 space-y-4 border-l-2 border-gray-100 pl-4">
                  <div v-for="reply in comment.replies" :key="reply.id" class="flex items-start space-x-2">
                    <img :src="reply.user?.profile_picture || '/default-avatar.png'" class="w-8 h-8 rounded-full object-cover">
                    <div class="bg-indigo-50/50 p-3 rounded-xl flex-1">
                      <p class="font-bold text-gray-900 text-xs">{{ reply.user?.name }}</p>
                      <p class="text-gray-700 text-sm mt-1">{{ reply.content }}</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useRoute } from 'vue-router';
import { useAuthStore } from '../stores/auth';
import axios from '../axios';

const route = useRoute();
const auth = useAuthStore();
const post = ref(null);
const loading = ref(true);
const comments = ref([]);
const newComment = ref('');
const activeReplyId = ref(null);
const replyContent = ref('');

// Like & Bookmark States
const isLiked = ref(false);
const likesCount = ref(0);
const isBookmarked = ref(false);

const fetchPostData = async () => {
  try {
    const postRes = await axios.get(`/posts/${route.params.id}`);
    post.value = postRes.data;
    likesCount.value = post.value.likes_count || 0;

    const commentRes = await axios.get(`/posts/${route.params.id}/comments`);
    comments.value = commentRes.data;

    if (auth.user) {
      const likeCheck = await axios.get(`/posts/${route.params.id}/like`);
      isLiked.value = likeCheck.data.liked;
      const bookmarkCheck = await axios.get(`/posts/${route.params.id}/bookmark`);
      isBookmarked.value = bookmarkCheck.data.bookmarked;
    }
  } catch (err) {
    console.error("Error loading details", err);
  } finally {
    loading.value = false;
  }
};

const toggleLike = async () => {
  if (!auth.user) return alert("Please login to like this post.");
  try {
    const res = await axios.post(`/posts/${post.value.id}/like`);
    isLiked.value = res.data.liked;
    likesCount.value = res.data.likes_count;
  } catch (err) { alert("Action failed."); }
};

const toggleBookmark = async () => {
  if (!auth.user) return alert("Please login to bookmark this post.");
  try {
    const res = await axios.post(`/posts/${post.value.id}/bookmark`);
    isBookmarked.value = res.data.bookmarked;
  } catch (err) { alert("Action failed."); }
};

const handleReplyClick = (commentId) => {
  if (!auth.user) return alert("Please login to reply to this comment.");
  activeReplyId.value = commentId;
};

const submitComment = async () => {
  if (!newComment.value.trim()) return;
  try {
    const res = await axios.post('/comments', { post_id: post.value.id, content: newComment.value });
    comments.value.unshift(res.data.comment);
    newComment.value = '';
  } catch (err) { alert('Error posting comment'); }
};

const submitReply = async (parentId) => {
  if (!replyContent.value.trim()) return;
  try {
    const res = await axios.post('/comments', { post_id: post.value.id, content: replyContent.value, parent_id: parentId });
    const parentComment = comments.value.find(c => c.id === parentId);
    if (!parentComment.replies) parentComment.replies = [];
    parentComment.replies.push(res.data.comment);
    replyContent.value = '';
    activeReplyId.value = null;
  } catch (err) { alert('Failed to send reply'); }
};

onMounted(fetchPostData);
</script>