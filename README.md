# Blog Management System

A full-stack blog management application built with Laravel REST API and Vue.js 3 with Vite.

## 📺 Project Demonstration

**Video Link:** [Watch the Demo Video Here](https://drive.google.com/file/d/1M89T7BOqcM1AnEF65szM1jtO1HLowMDt/view?usp=sharing)

---

## 🚀 Tech Stack

- **Backend:** Laravel 10/11 (REST API), Laravel Sanctum (Auth), MySQL
- **Frontend:** Vue.js 3 (Composition API), Vite, Vue Router, Axios, Tailwind CSS

---

## ✨ Key Features

- **Authentication:** Login, Register (Unique username), Profile Picture upload, Forget & Reset Password.
- **Post Management:** Create, Edit, Delete (Own posts), Public/Private visibility.
- **Interactions:** Like/Unlike, Multi-tagging (Many-to-Many), Bookmark system.
- **Comments:** Nested (Reply) comments on public posts.
- **Guest Access:** Guests can only view public posts and comments.

---

## 📂 Project Structure

```text
.
├── backend/                # Laravel API folder
│   ├── app/                # Models, Controllers, Middleware
│   ├── config/             # Configuration files
│   ├── database/           # Migrations & Seeders
│   ├── routes/api.php      # Main API routes
│   └── storage/            # Uploaded images & logs
├── frontend/               # Vue.js 3 + Vite folder
│   ├── src/
│   │   ├── axios/          # Axios instance & interceptors
│   │   ├── components/     # Reusable Vue components
│   │   ├── router/         # Vue Router (index.js)
│   │   ├── stores/         # Pinia/State management (auth.js)
│   │   └── views/          # Pages (Login, Home, PostDetail, etc.)
│   └── vite.config.js
├── blog-management-system.sql         # Database export file
└── README.md

```

## Default Profile Picture

If a user doesn't upload a profile picture, a default image is assigned at `profile_pictures/default.png`. Make sure to create this file in `backend/storage/app/public/profile_pictures/` or update the default path in the User model.

## Video Demonstration

**Video Link:** [Add your Google Drive or YouTube link here]

## Notes

- The project uses Laravel Sanctum for API authentication
- Images are stored in `backend/storage/app/public/`
- Make sure to run `php artisan storage:link` to create a symbolic link for public access
- CORS is configured for `http://localhost:3000`
- The frontend proxy is configured to forward `/api` requests to `http://localhost:8000`

## Submission

- ✅ GitHub repository created
- ✅ Database SQL file included (can be exported from migrations)
- ✅ Clean, readable, and well-organized code
- ✅ README.md with project documentation
- ⏳ Video demonstration (3-3.5 minutes) - **To be added**
- ✅ All functional requirements implemented
- ✅ All Vue.js requirements implemented

## License

This project is for educational purposes.
