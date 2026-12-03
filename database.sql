CREATE TABLE admins (id INT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(80) NOT NULL UNIQUE, password_hash VARCHAR(255) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE products (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(160) NOT NULL, description TEXT, image TEXT, is_active TINYINT(1) DEFAULT 1, sort_order INT DEFAULT 0, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE testimonials (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(150) NOT NULL, designation VARCHAR(180), quote TEXT NOT NULL, is_active TINYINT(1) DEFAULT 1, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE enquiries (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(150) NOT NULL, company VARCHAR(180), email VARCHAR(190) NOT NULL, phone VARCHAR(60), product VARCHAR(180), message TEXT NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE settings (setting_key VARCHAR(100) PRIMARY KEY, setting_value TEXT);
INSERT INTO admins(username,password_hash) VALUES('admin','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');
INSERT INTO settings(setting_key,setting_value) VALUES ('site_name','ZoyaNexus Food'),('email','info@zoyanexusfood.com'),('phone','+91 00000 00000'),('whatsapp',''),('address','');
INSERT INTO products(name,description,image,sort_order) VALUES
('Rice & Grains','Quality staples for everyday demand.','https://images.unsplash.com/photo-1586201375761-83865001e31c?auto=format&fit=crop&w=800&q=80',1),
('Pulses & Lentils','A versatile range of pantry essentials.','https://images.unsplash.com/photo-1515543904379-3d757e2?auto=format&fit=crop&w=800&q=80',2),
('Spices & Seasonings','Aromatic ingredients for global kitchens.','https://images.unsplash.com/photo-1596040033229-a9821ebd058d?auto=format&fit=crop&w=800&q=80',3),
('Sugar & Sweeteners','Essential ingredients for food businesses.','https://images.unsplash.com/photo-1581798459219-318e76aecc7b?auto=format&fit=crop&w=800&q=80',4),
('Edible Oils','Cooking oils for wholesale requirements.','https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=800&q=80',5),
('Dry Fruits','Selected nuts and dried fruit products.','https://images.unsplash.com/photo-1508747703725-719777637510?auto=format&fit=crop&w=800&q=80',6);
