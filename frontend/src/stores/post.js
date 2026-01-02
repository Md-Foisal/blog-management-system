import { defineStore } from 'pinia';
import axios from '../axios';

export const usePostStore = defineStore('post', {
  state: () => ({
    posts: [],
    loading: false
  }),
  actions: {
    async fetchPosts() {
      this.loading = true;
      try {
        const response = await axios.get('/posts');
        this.posts = response.data.data; 
      } catch (error) {
        console.error('Error fetching posts:', error);
      } finally {
        this.loading = false;
      }
    },
    async deletePost(id) {
      if (confirm('Are you sure you want to delete this post?')) {
        try {
          await axios.delete(`/posts/${id}`);
          this.posts = this.posts.filter(post => post.id !== id);
        } catch (error) {
          alert('There was an error deleting the post.');
        }
      }
    }
  }
});