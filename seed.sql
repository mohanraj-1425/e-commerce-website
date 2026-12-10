-- ShopEasy Database Seed
CREATE TABLE IF NOT EXISTS categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  description TEXT
);

CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  description TEXT,
  price REAL NOT NULL,
  stock INTEGER DEFAULT 50,
  category_id INTEGER,
  image_url TEXT,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  role TEXT DEFAULT 'user',
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO categories (id, name, description) VALUES
(1, 'Electronics', 'Gadgets and devices'),
(2, 'Fashion', 'Clothing and accessories'),
(3, 'Home & Kitchen', 'Home essentials');

INSERT OR IGNORE INTO products (id, name, description, price, stock, category_id, image_url) VALUES
(1, 'Wireless Headphones', 'Premium noise cancelling wireless headphones with 30hr battery', 2999, 50, 1, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500'),
(2, 'Smart Watch', 'Fitness tracking smartwatch with heart rate monitor', 4999, 30, 1, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500'),
(3, 'Running Shoes', 'Lightweight comfortable running shoes for daily use', 2499, 100, 2, 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500'),
(4, 'Backpack', 'Waterproof travel backpack with laptop compartment', 1299, 80, 2, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500'),
(5, 'Coffee Maker', 'Automatic drip coffee maker with timer', 3499, 20, 3, 'https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=500'),
(6, 'Sunglasses', 'UV protection stylish sunglasses', 999, 60, 2, 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500');

INSERT OR IGNORE INTO users (id, name, email, password, role) VALUES
(1, 'Admin', 'admin@shopeasy.com', 'admin123', 'admin'),
(2, 'Test User', 'test@test.com', '123456', 'user');
