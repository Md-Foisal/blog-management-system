# Database Setup Instructions

## MySQL Configuration

Make sure your `.env` file in the `backend` directory has the following MySQL configuration:

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=blog_management
DB_USERNAME=your_mysql_username
DB_PASSWORD=your_mysql_password
```

## Steps to Setup

1. Create a MySQL database named `blog_management`
2. Update the `.env` file with your MySQL credentials
3. Run migrations: `php artisan migrate`
4. Create storage link: `php artisan storage:link`

## Important Notes

- Do NOT use SQLite. The assignment requires MySQL.
- Make sure MySQL service is running before running migrations.
- The default profile picture path is `profile_pictures/default.png` - this will be handled by the frontend using ui-avatars.com API.


