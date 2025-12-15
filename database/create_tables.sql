DROP TABLE IF EXISTS PRODUCT_IMAGES;
DROP TABLE IF EXISTS PRODUCT_STOCK;
DROP TABLE IF EXISTS PRODUCT_COLOR_SIZES;
DROP TABLE IF EXISTS PRODUCT_COLORS;
DROP TABLE IF EXISTS PRODUCTS;
DROP TABLE IF EXISTS SIZES;
DROP TABLE IF EXISTS COLORS;


-- -----------------------------------------------------------
-- 1. Base Tables (Must be created first)
-- -----------------------------------------------------------

-- Table: COLORS
CREATE TABLE COLORS (
    color_id INT PRIMARY KEY,
    color_name VARCHAR(50) UNIQUE NOT NULL 
);

-- Table: SIZES
CREATE TABLE SIZES (
    size_id INT PRIMARY KEY,
    size_label VARCHAR(50) UNIQUE NOT NULL 
);

-- Table: PRODUCTS
CREATE TABLE PRODUCTS (
    product_id INT PRIMARY KEY,
    brand VARCHAR(100) NOT NULL,
    name VARCHAR(255), 
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    description TEXT NOT NULL
);

-- -----------------------------------------------------------
-- 2. Intermediary Tables (Using Composite Primary Keys)
-- -----------------------------------------------------------

-- Table: PRODUCT_COLORS
-- Links PRODUCTS and COLORS
CREATE TABLE PRODUCT_COLORS (
    product_id INT NOT NULL,
    color_id INT NOT NULL,

    PRIMARY KEY (product_id, color_id),

    FOREIGN KEY (product_id) REFERENCES PRODUCTS(product_id) ON DELETE CASCADE,
    FOREIGN KEY (color_id) REFERENCES COLORS(color_id) ON DELETE RESTRICT
);

-- Table: PRODUCT_COLOR_SIZES
-- Links PRODUCT_COLORS (Product + Color) to SIZES
CREATE TABLE PRODUCT_COLOR_SIZES (
    product_id INT NOT NULL,
    color_id INT NOT NULL,
    size_id INT NOT NULL,

    PRIMARY KEY (product_id, color_id, size_id),

    FOREIGN KEY (product_id, color_id) REFERENCES PRODUCT_COLORS(product_id, color_id) ON DELETE CASCADE,
    FOREIGN KEY (size_id) REFERENCES SIZES(size_id) ON DELETE RESTRICT
);

-- -----------------------------------------------------------
-- 3. Detail Tables (Referencing the valid combinations)
-- -----------------------------------------------------------

-- Table: PRODUCT_STOCK
-- Stores stock for a valid Product/Color/Size combination
CREATE TABLE PRODUCT_STOCK (
    product_id INT NOT NULL,
    color_id INT NOT NULL,
    size_id INT NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0),

    PRIMARY KEY (product_id, color_id, size_id),

    FOREIGN KEY (product_id, color_id, size_id) REFERENCES PRODUCT_COLOR_SIZES(product_id, color_id, size_id) ON DELETE CASCADE
);

-- Table: PRODUCT_IMAGES
-- Stores images for a valid Product/Color combination
CREATE TABLE PRODUCT_IMAGES (
    product_id INT NOT NULL,
    color_id INT NOT NULL,
    image_index INT NOT NULL,
    image_path VARCHAR(255) UNIQUE NOT NULL, 

    PRIMARY KEY (product_id, color_id, image_index),

    FOREIGN KEY (product_id, color_id) REFERENCES PRODUCT_COLORS(product_id, color_id) ON DELETE CASCADE
);