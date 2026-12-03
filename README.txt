ZOYANEXUS FOOD WEBSITE - HOSTINGER INSTALLATION

REQUIREMENTS
- PHP 8.1 or newer
- MySQL/MariaDB
- Hosting with PDO MySQL enabled

INSTALL
1. Create a MySQL database and database user in Hostinger hPanel.
2. Open phpMyAdmin, select the new database, Import database.sql.
3. In File Manager, upload this project ZIP to public_html and extract it.
4. Copy config/database.sample.php to config/database.php.
5. Edit config/database.php and enter your database host, name, username and password.
6. Open your domain. The website should load.

ADMIN
URL: https://your-domain.com/admin/login.php
Username: admin
Password: password

IMPORTANT SECURITY STEP
Immediately log in and change the default admin password. For this starter package, the admin password is seeded as 'password'. You can generate a new hash using:
php -r "echo password_hash('YOUR_NEW_PASSWORD', PASSWORD_DEFAULT), PHP_EOL;"
Then update admins.password_hash for username admin in phpMyAdmin.

CUSTOMIZE
- Admin > Products: add, edit, hide or delete product categories. Use image URLs for product photos.
- Admin > Testimonials: add customer reviews.
- Admin > Website Settings: update company name, email, phone, WhatsApp and address.
- Admin > Enquiries: review website contact form submissions.

NOTES
- Replace all placeholder contact details before publishing.
- Replace sample product images and sample text with accurate company information.
- This is a starter corporate website. No payment, customer order tracking or ecommerce checkout is included.
- Contact form submissions are saved in the database; email notifications are not configured.
