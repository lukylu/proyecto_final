-- Crear la base de datos
-- Create the database
CREATE DATABASE IF NOT EXISTS nexline;
USE nexline;

-- Tabla de Usuarios
-- Users Table
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    address TEXT,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

-- Tabla de Categorías
-- Categories Table
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Productos
-- Products Table
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    category_id INT,
    brand VARCHAR(50),
    image_url VARCHAR(255),
    size VARCHAR(10),
    color VARCHAR(30),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Tabla de Carrito
-- Cart Table
CREATE TABLE cart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'purchased', 'abandoned') DEFAULT 'active',
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Tabla de Items del Carrito
-- Cart Items Table
CREATE TABLE cart_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cart_id INT,
    product_id INT,
    quantity INT NOT NULL DEFAULT 1,
    price_at_time DECIMAL(10,2) NOT NULL,
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (cart_id) REFERENCES cart(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Tabla de Pedidos
-- Orders Table
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    total_amount DECIMAL(10,2) NOT NULL,
    shipping_address TEXT NOT NULL,
    order_status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Tabla de Detalles de Pedidos
-- Order Details Table
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price_at_time DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insertar categorías iniciales
-- Insert initial categories
INSERT INTO categories (name, description) VALUES
('Bambas', 'Calzado deportivo y casual'),
('Chaquetas', 'Chaquetas y abrigos'),
('Camisetas', 'Camisetas de varios estilos'),
('Sudaderas', 'Sudaderas con y sin capucha');

-- Insertar algunos productos de ejemplo
-- Insert sample products
INSERT INTO products (name, description, price, stock, category_id, brand, image_url, size) VALUES
('Bambas Adidas 1', 'Zapatillas deportivas Adidas', 89.99, 50, 1, 'Adidas', '/images/bambas/bambasAdidas1.jpg', '42'),
('Chaqueta Ferrari 1', 'Chaqueta oficial Ferrari', 199.99, 30, 2, 'Ferrari', '/images/chaquetas/chaquetaFerrari1.jpg', 'M'),
('Bambas NB 1', 'Zapatillas New Balance', 79.99, 40, 1, 'New Balance', '/images/bambas/bambasNB1.jpg', '41'),
('Camiseta Nike 1', 'Camiseta deportiva Nike', 29.99, 100, 3, 'Nike', '/images/camisetas/camisetaNike1.jpg', 'L'),
('Bambas DC Shoes 1', 'Zapatillas DC Shoes', 69.99, 35, 1, 'DC Shoes', '/images/bambas/bambasDCShoes1.jpg', '43'),
('Chaqueta Nike 1', 'Chaqueta deportiva Nike', 89.99, 45, 2, 'Nike', '/images/chaquetas/chaquetaNike1.jpg', 'L'),
('Chaqueta Nike 2', 'Chaqueta de invierno Nike', 119.99, 25, 2, 'Nike', '/images/chaquetas/chaquetaNike2.jpg', 'M'),
('Sudadera Nike 1', 'Sudadera básica Nike', 59.99, 75, 4, 'Nike', '/images/sudaderas/sudaderaNike1.jpg', 'M'),
('Sudadera Nike 2', 'Sudadera con capucha Nike', 69.99, 60, 4, 'Nike', '/images/sudaderas/sudaderaNike2.jpg', 'L'),
('Sudadera Nike 3', 'Sudadera deportiva Nike', 64.99, 55, 4, 'Nike', '/images/sudaderas/sudaderaNike3.jpg', 'S'),
('Sudadera Nike 4', 'Sudadera premium Nike', 79.99, 40, 4, 'Nike', '/images/sudaderas/sudaderaNike4.jpg', 'XL'),
('Bambas Nike 1', 'Zapatillas Nike Air', 109.99, 30, 1, 'Nike', '/images/bambas/bambasNike1.jpg', '44'),
('Sudadera Nike 5', 'Sudadera de entrenamiento Nike', 74.99, 50, 4, 'Nike', '/images/sudaderas/sudaderaNike5.jpg', 'M'),
('Sudadera Nike 6', 'Sudadera lifestyle Nike', 69.99, 45, 4, 'Nike', '/images/sudaderas/sudaderaNike6.jpg', 'L');

-- Crear índices para mejorar el rendimiento
-- Create indexes to improve performance
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_cart_items_cart ON cart_items(cart_id);
CREATE INDEX idx_cart_items_product ON cart_items(product_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);