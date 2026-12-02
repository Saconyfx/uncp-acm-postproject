# UNCP ACM Chapter post-project website

Student: Chidubem Chukwu

A new PHP/MySQL website built for the post-project assignment. It is separate from Project Parts 1–3.

## Features
Home, About, Events, Resources, Registration, Login, Dashboard and Edit Profile pages. Members can sign up for and cancel sample events. Membership records, profiles and event sign-ups persist in MySQL. Public content labels sample events and avoids invented chapter officials or schedules.

## Windows XAMPP setup
1. Extract this folder to C:\xampp\htdocs\UNCP_ACM_PostProject.
2. Start Apache and MySQL in XAMPP.
3. Open http://localhost/phpmyadmin and use Import to import schema.sql. This creates a NEW database called uncp_acm_postproject. Existing assignment databases are not modified.
4. The default connection is 127.0.0.1:3306, root, empty password. If yours differs, copy config.example.php to config.php and edit that local copy. config.php is ignored by Git.
5. Open http://localhost/UNCP_ACM_PostProject/index.php.
6. Register a new account with a password of at least 12 characters. No accounts or plaintext passwords are included.
7. Sign up for a sample event, view it in Dashboard, edit your profile and sign out.
Requirements: PHP 8.1+, pdo_mysql, mbstring, MySQL or MariaDB; Apache for .htaccess access rules.

## Pages for screenshots
- index.php?page=home (home.png)
- index.php?page=about (about.png)
- index.php?page=events (events.png)
- index.php?page=resources (resources.png)
- index.php?page=register (register.png)
- index.php?page=login (login.png)
- index.php?page=dashboard after login (dashboard.png)
- index.php?page=profile after login (profile.png)
Save ACTUAL browser screenshots in screenshots before submitting. See screenshots/CHECKLIST.md.
Do not use a real password or private information in screenshots. Registration screenshots can show blank or masked password fields.

## Structure
app.php: session setup, database connection, helpers and CSRF protection.
index.php: request handling and eight page views.
assets/style.css: responsive layout.
assets/app.js: mobile navigation, show/hide password and event category filters.
schema.sql: database tables and sample events.
TESTING.md: verification performed and remaining checks.

## GitHub submission
Create a repository named uncp-acm-postproject in your GitHub account. Do not upload config.php or real member data. Upload the project source, documentation and actual screenshots. Submit the repository URL.
Git commands from this folder:
git init
git add .
git commit -m "Build UNCP ACM post-project website"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/uncp-acm-postproject.git
git push -u origin main

Use GitHub's upload-files option instead if preferred.

## Important limits
This is a local coursework application, not an official university service. PHP/MySQL execution and browser screenshots must be checked on XAMPP; this package has not yet been tested against your local server.
Authentication uses password_hash/password_verify, prepared statements, regenerated session IDs, CSRF tokens and escaped output. The login attempt limit is session-based only; production needs a durable server-side rate limiter, HTTPS, a restricted DB account, backups and an account recovery workflow.
External Google Fonts are optional; system-font fallbacks keep the site readable offline. The acm text mark and CSS illustration are original coursework styling, not official logos.

