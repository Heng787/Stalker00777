# Inventory Management System

Midterm project for Mobile Programming course.
A Flutter mobile application for managing product inventory using a PHP backend and PostgreSQL database.

## Setup Instructions

**Backend**

1. Import the database schema from `database.sql` (or create `tblproduct` table manually).
2. Move the `php_backend` folder contents to XAMPP `htdocs`.
3. Configure `db_connect.php` with your local postgres credentials.
   - Note: The password in the uploaded file is a placeholder.

**Mobile App**

1. Check `lib/product_list_screen.dart` and update the IP address to match your local machine.
2. Run `flutter pub get`.
3. Build on Android emulator or physical device.

## Tech Stack

- Flutter / Dart
- PHP (PDO)
- PostgreSQL
- XAMPP

## Features

- View product list (fetch from API).
- Add new products with image upload (Multipart request).
- Edit and Delete functionality.
- Custom UI with Indigo theme.
