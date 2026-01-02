import { createApp } from 'vue'  // Import Vue.js
import { createPinia } from 'pinia'  // Import Pinia for state management
import './style.css'
import App from './App.vue'  // Import the main App component
import router from './router' // Import the router

// Create Vue app instance
const app = createApp(App)

// Create Pinia instance
const pinia = createPinia()

// Use Pinia and Router in the Vue app
app.use(pinia)
app.use(router)

// Mount the app to the DOM
app.mount('#app')
