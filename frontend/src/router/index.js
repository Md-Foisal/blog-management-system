import { createRouter, createWebHistory } from 'vue-router';
import { useAuthStore } from '../stores/auth'; 
import HomeView from '../views/HomeView.vue';
import LoginView from '../views/LoginView.vue';
import DashboardView from '../views/DashboardView.vue';
import RegisterView from '../views/RegisterView.vue';
import CreatePostView from '../views/CreatePostView.vue';
import EditPostView from '../views/EditPostView.vue'; 
import PostDetailView from '../views/PostDetailView.vue';
import BookmarkView from '../views/BookmarkView.vue'; 
import ForgotPassword from '../views/ForgotPassword.vue'; 
import ResetPassword from '../views/ResetPassword.vue'; 
import ChangePassword from '../views/ChangePassword.vue';

const routes = [
  { path: '/', name: 'home', component: HomeView },
  { path: '/login', name: 'login', component: LoginView },
  { path: '/register', name: 'register', component: RegisterView },
  { path: '/forgot-password', name: 'forgot-password', component: ForgotPassword },
  { path: '/reset-password', name: 'reset-password', component: ResetPassword },
  {
    path: '/change-password',
    name: 'change-password',
    component: ChangePassword,
    meta: { requiresAuth: true } 
  },
  {
    path: '/dashboard',
    name: 'dashboard',
    component: DashboardView,
    meta: { requiresAuth: true } 
  },
  {
    path: '/bookmarks',
    name: 'bookmarks',
    component: BookmarkView,
    meta: { requiresAuth: true } 
  },
  { 
    path: '/create-post', 
    name: 'create-post', 
    component: CreatePostView,
    meta: { requiresAuth: true } 
  },
  {
    path: '/edit-post/:id',
    name: 'edit-post',
    component: EditPostView,
    meta: { requiresAuth: true }
  },
  {
    path: '/posts/:id',
    name: 'post-detail',
    component: PostDetailView
  }
];

const router = createRouter({
  history: createWebHistory(),
  routes
});

router.beforeEach((to, from, next) => {
  const auth = useAuthStore();
  if (to.meta.requiresAuth && !auth.isAuthenticated) {
    next('/login');
  } else {
    next();
  }
});

export default router;