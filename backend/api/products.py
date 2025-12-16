from flask import Blueprint, request, jsonify
from db import get_db_connection
from psycopg2 import errors

products_blueprint = Blueprint('products', __name__)

# -------------------------------------
# 1 - PRODUCT
# -------------------------------------

# GET /products
# List all products with basic details
# Returns product ID, brand, name, category, and price
# Requests format:
# /products
# Response format:
# {
#     "status": "success",
#     "products": [
#         {
#             "id": 1,
#             "brand": "Brand A",
#             "name": "Product A",
#             "category": "Category 1",
#             "price": 19.99
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products', methods=['GET'])
def get_products():
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            SELECT product_id, brand, name, category, price
            FROM products;
        ''')

        products = cur.fetchall()
        cur.close()
        conn.close()

        products_list = [
            {
                'id': row[0],
                'brand': row[1],
                'name': row[2],
                'category': row[3],
                'price': float(row[4])
            } for row in products
        ]
        return jsonify({'status': 'success', 'products': products_list}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
    
# GET /products/<int:product_id>
# Get detailed information about a specific product
# Returns product ID, brand, name, category, price, and description
# Requests format:
# /products/1
# Response format:
# {
#     "status": "success",
#     "product": {
#         "id": 1,
#         "brand": "Brand A",
#         "name": "Product A",
#         "category": "Category 1",
#         "price": 19.99,
#         "description": "Detailed description of Product A"
#     }
# }
@products_blueprint.route('/products/<int:product_id>', methods=['GET'])
def get_product_details(product_id):
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            SELECT product_id, brand, name, category, price, description
            FROM products
            WHERE product_id = %s;
        ''', (product_id,))

        product = cur.fetchone()
        cur.close()
        conn.close()

        if product:
            product_details = {
                'id': product[0],
                'brand': product[1],
                'name': product[2],
                'category': product[3],
                'price': float(product[4]),
                'description': product[5]
            }
            return jsonify({'status': 'success', 'product': product_details}), 200
        else:
            return jsonify({'status': 'error', 'message': 'Product not found'}), 404
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# GET /products/search?brand=BrandA&name=ProductA
# Search products by brand or name
# Expects query parameters 'brand' and/or 'name'
# Returns matching products with basic details
# Requests format:
# /products/search?brand=BrandA&name=ProductA&category=Category1
# /products/search?brand=BrandA&name=ProductA
# /products/search?brand=BrandA&category=Category1
# /products/search?name=ProductA&category=Category1
# /products/search?brand=BrandA
# /products/search?name=ProductA
# /products/search?category=Category1
# Response format:
# {
#     "status": "success",
#     "products": [
#         {
#             "id": 1,
#             "brand": "Brand A",
#             "name": "Product A",
#             "category": "Category 1",
#             "price": 19.99
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products/search', methods=['GET'])
def search_products():
    try:
        brand = request.args.get('brand')
        name = request.args.get('name')
        category = request.args.get('category')

        conn = get_db_connection()
        cur = conn.cursor()

        query = '''
            SELECT product_id, brand, name, category, price 
            FROM products 
            WHERE 1=1
        '''
        params = []

        # For each search field, split the query into words and search for each word individually
        # using case-insensitive regex with word boundaries (\y) to avoid partial matches like 'men' in 'women'.
        if brand:
            for term in brand.split():
                query += ' AND brand ~* %s'
                params.append(fr'\y{term}\y')
        if name:
            for term in name.split():
                query += ' AND name ~* %s'
                params.append(fr'\y{term}\y')
        if category:
            for term in category.split():
                query += ' AND category ~* %s'
                params.append(fr'\y{term}\y')

        cur.execute(query, tuple(params))
        products = cur.fetchall()
        cur.close()
        conn.close()

        products_list = [
            {
                'id': row[0],
                'brand': row[1],
                'name': row[2],
                'category': row[3],
                'price': float(row[4])
            } for row in products
        ]
        return jsonify({'status': 'success', 'products': products_list}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# POST /products
# Add a new product
# Expects JSON body with product details, colors, sizes, stock, and thresholds
# Returns product ID of the newly added product
# Request format:
# {
#     "brand": "Brand A",
#     "name": "Product A",
#     "category": "Category 1",
#     "price": 19.99,
#     "description": "Detailed description of Product A",
#     "colors": [
#         {
#             "color_name": "Red",
#             "image_path": "/images/product_a_red.jpg",
#             "sizes": [
#                 {
#                     "size_label": "UK 3.5",
#                     "stock": 50,
#                     "threshold": 5,
#                     "status": "In Stock"
#                 }
#             ]
#         }
#     ]
# }
# Response format:
# {
#     "status": "success",
#     "product_id": 1
# }
@products_blueprint.route('/products', methods=['POST'])
def add_product():
    try:
        data = request.get_json()

        # PRODUCTS table fields
        brand = data.get('brand')
        name = data.get('name')
        category = data.get('category')
        price = data.get('price')
        description = data.get('description')

        # PRODUCT_COLORS table fields
        colors = data.get('colors')

        # Validate required fields
        if not all([brand, name, category, price, description]):
            return jsonify({'status': 'error', 'message': 'Missing required fields'}), 400

        conn = get_db_connection()
        cur = conn.cursor()

        # Check if product with same name exists (case-insensitive)
        cur.execute('SELECT product_id FROM products WHERE name ILIKE %s;', (name,))
        if cur.fetchone():
            return jsonify({'status': 'error', 'message': f'Product with name "{name}" already exists'}), 409

        # Check for existing brand and category to maintain casing consistency
        cur.execute('SELECT DISTINCT brand FROM products WHERE brand ILIKE %s;', (brand,))
        existing_brand = cur.fetchone()
        if existing_brand:
            brand = existing_brand[0]

        cur.execute('SELECT DISTINCT category FROM products WHERE category ILIKE %s;', (category,))
        existing_category = cur.fetchone()
        if existing_category:
            category = existing_category[0]

        # Insert into PRODUCTS
        cur.execute('''
            INSERT INTO products (brand, name, category, price, description) 
            VALUES (%s, %s, %s, %s, %s) 
            RETURNING product_id;
        ''', (brand, name, category, price, description))
        new_product_id = cur.fetchone()[0]

        for color in colors:
            color_name = color['color_name']
            image_path = color['image_path']
            sizes = color['sizes']

            cur.execute('SELECT color_id FROM colors WHERE color_name ILIKE %s;', (color_name,))
            color_row = cur.fetchone()
            if color_row:
                color_id = color_row[0]
            else:
                cur.execute('''
                    INSERT INTO colors (color_name)
                    VALUES (%s)
                    RETURNING color_id;
                ''', (color_name,))
                color_id = cur.fetchone()[0]

            # Insert into PRODUCT_COLORS
            cur.execute('''
                INSERT INTO product_colors (product_id, color_id, image_path) 
                VALUES (%s, %s, %s);
            ''', (new_product_id, color_id, image_path))

            for size in sizes:
                size_label = size['size_label']
                stock = size.get('stock', 0)
                threshold = size['threshold']
                status = 'In Stock' if stock > threshold else 'Out of Stock' if stock == 0 else 'Low Stock'

                cur.execute('SELECT size_id FROM sizes WHERE size_label ILIKE %s;', (size_label,))
                size_row = cur.fetchone()
                if size_row:
                    size_id = size_row[0]
                else:
                    cur.execute('''
                        INSERT INTO sizes (size_label)
                        VALUES (%s)
                        RETURNING size_id;''', (size_label,)
                    )
                    size_id = cur.fetchone()[0]
                
                # Insert into PRODUCT_COLOR_SIZES
                cur.execute('''
                    INSERT INTO product_color_sizes (product_id, color_id, size_id) 
                    VALUES (%s, %s, %s);
                ''', (new_product_id, color_id, size_id))

                # Insert into PRODUCT_STOCK
                cur.execute('''
                    INSERT INTO product_stock (product_id, color_id, size_id, stock, threshold, status) 
                    VALUES (%s, %s, %s, %s, %s, %s);
                ''', (new_product_id, color_id, size_id, stock, threshold, status))

        conn.commit()
        cur.close()
        conn.close()

        return jsonify({'status': 'success', 'product_id': new_product_id}), 201
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
    
# PUT /products/<int:product_id>
# Update an existing product
# Expects JSON body with product details to update
# Returns success message
# Request format:
# {
#     "brand": "Brand A",
#     "name": "Product A",
#     "category": "Category 1",
#     "price": 19.99,
#     "description": "Detailed description of Product A"
# }
# {
#    "brand": "Brand New",
# }
# Response format:
# {
#     "status": "success"
# }
@products_blueprint.route('/products/<int:product_id>', methods=['PUT'])
def update_product(product_id):
    try:
        data = request.get_json()

        # PRODUCTS table fields
        brand = data.get('brand')
        name = data.get('name')
        category = data.get('category')
        price = data.get('price')
        description = data.get('description')

        # Validate at least one field to update
        if not any([brand, name, category, price, description]):
            return jsonify({'status': 'error', 'message': 'No fields to update'}), 400

        conn = get_db_connection()
        cur = conn.cursor()

        # Build dynamic update query
        # PRODUCTS table
        update_fields = []
        update_values = []
        if brand:
            update_fields.append('brand = %s')
            update_values.append(brand)
        if name:
            update_fields.append('name = %s')
            update_values.append(name)
        if category:
            update_fields.append('category = %s')
            update_values.append(category)
        if price:
            update_fields.append('price = %s')
            update_values.append(price)
        if description:
            update_fields.append('description = %s')
            update_values.append(description)

        update_query = 'UPDATE products SET ' + ', '.join(update_fields) + ' WHERE product_id = %s;'
        update_values.append(product_id)

        cur.execute(update_query, update_values)
        conn.commit()
        cur.close()
        conn.close()

        return jsonify({'status': 'success'}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# DELETE /products/<int:product_id>
# Delete a product
# Returns success message
# Request format:
# /products/1
# Response format:
# {
#     "status": "success"
# }
@products_blueprint.route('/products/<int:product_id>', methods=['DELETE'])
def delete_product(product_id):
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        # Delete from PRODUCTS
        cur.execute('DELETE FROM products WHERE product_id = %s;', (product_id,))

        conn.commit()
        cur.close()
        conn.close()

        return jsonify({'status': 'success'}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# -------------------------------------
# 2 - PRODUCT COLORS
# -------------------------------------

# GET /products/:product_id/colors
# Get all colors with image paths for a specific product
# Returns color names and image paths
# Requests format:
# /products/1/colors
# Response format:
# {
#     "status": "success",
#     "colors": [
#         {
#             "color_id": 1,
#             "color_name": "Red",
#             "image_path": "/images/product_a_red.jpg"
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products/<int:product_id>/colors', methods=['GET'])
def get_product_colors(product_id):
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute('''
            SELECT c.color_id, c.color_name, pc.image_path
            FROM product_colors pc
            JOIN colors c ON pc.color_id = c.color_id
            WHERE pc.product_id = %s;
        ''', (product_id,))
        colors = cur.fetchall()
        cur.close()
        conn.close()

        colors_list = [
            {
                'color_id': row[0],
                'color_name': row[1],
                'image_path': row[2]
            } if row[2] else {
                'color_id': row[0],
                'color_name': row[1],
                'image_path': row[2]
            } for row in colors
        ]
        return jsonify({'status': 'success', 'colors': colors_list})
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# POST /products/:product_id/colors
# Add a new color and image path to a specific product
# Request format:
# {
#     "colors": [
#         {
#             "color_name": "Red",
#             "image_path": "/images/product_a_red.jpg"
#         },
#         ...
#     ]
# }
# Response format:
# {
#     "status": "success",
#     "colors": [
#         {
#             "color_id": 1,
#             "color_name": "Red",
#             "image_path": "/images/product_a_red.jpg"
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products/<int:product_id>/colors', methods=['POST'])
def add_product_color(product_id):
    try:
        data = request.get_json()
        colors = data.get('colors', [])

        if not colors:
            return jsonify({'status': 'error', 'message': 'No colors provided'}), 400

        conn = get_db_connection()
        cur = conn.cursor()
        color_id = None

        for color in colors:
            color_name = color['color_name']
            image_path = color['image_path']

            cur.execute('SELECT color_id FROM colors WHERE color_name ILIKE %s;', (color_name,))
            color_row = cur.fetchone()
            if color_row:
                color_id = color_row[0]
            else:
                cur.execute('''
                    INSERT INTO colors (color_name)
                    VALUES (%s)
                    RETURNING color_id;
                ''', (color_name,))
                color_id = cur.fetchone()[0]

            # Insert into PRODUCT_COLORS
            cur.execute('''
                INSERT INTO product_colors (product_id, color_id, image_path) 
                VALUES (%s, %s, %s);
            ''', (product_id, color_id, image_path))

        conn.commit()
        cur.close()
        conn.close()

        color_list = [
            {
                'color_id': color_id,
                'color_name': row['color_name'],
                'image_path': row['image_path']
            } for row in colors
        ]
        return jsonify({'status': 'success', 'colors': color_list})
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# DELETE /products/:product_id/colors/:color_id
# Delete a color from a specific product
# Returns success message
# Request format:
# /products/1/colors/1
# Response format:
# {
#     "status": "success"
# }
@products_blueprint.route('/products/<int:product_id>/colors/<int:color_id>', methods=['DELETE'])
def delete_product_color(product_id, color_id):
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        # Delete from PRODUCT_COLORS
        cur.execute('''
            DELETE FROM product_colors 
            WHERE product_id = %s AND color_id = %s;
        ''', (product_id, color_id))

        conn.commit()
        cur.close()
        conn.close()

        return jsonify({'status': 'success'}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# -------------------------------------
# 3 - PRODUCT COLOR SIZES
# -------------------------------------

# GET /products/:product_id/colors/:color_id/sizes
# Get all sizes with stock information for a specific product color
# Returns size labels, stock, threshold, and status
# Requests format:
# /products/1/colors/1/sizes
# Response format:
# {
#     "status": "success",
#     "sizes": [
#         {
#             "size_id": 1,
#             "size_label": "UK 3.5",
#             "stock": 50,
#             "threshold": 5,
#             "status": "In Stock"
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products/<int:product_id>/colors/<int:color_id>/sizes', methods=['GET'])
def get_product_color_sizes(product_id, color_id):
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute('''
            SELECT s.size_id, s.size_label, ps.stock, ps.threshold, ps.status 
            FROM product_stock ps
            JOIN sizes s ON ps.size_id = s.size_id
            WHERE ps.product_id = %s AND ps.color_id = %s;
        ''', (product_id, color_id))
        sizes = cur.fetchall()
        cur.close()
        conn.close()

        sizes_list = [
            {
                'size_id': row[0],
                'size_label': row[1],
                'stock': row[2],
                'threshold': row[3],
                'status': row[4]
            } for row in sizes
        ]
        return jsonify({'status': 'success', 'sizes': sizes_list}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# POST /products/:product_id/colors/:color_id/sizes
# Add a new size with stock information to a specific product color
# Request format:
# {
#     "sizes": [
#         {
#             "size_label": "UK 3.5",
#             "stock": 50,
#             "threshold": 5
#         },
#         ...
#     ]
# }
# Response format:
# {
#     "status": "success"
#     "sizes": [
#         {
#             "size_id": 1,
#             "size_label": "UK 3.5",
#             "stock": 50,
#             "threshold": 5,
#             "status": "In Stock"
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products/<int:product_id>/colors/<int:color_id>/sizes', methods=['POST'])
def add_product_color_size(product_id, color_id):
    try:
        data = request.get_json()
        sizes = data.get('sizes', [])

        if not sizes:
            return jsonify({'status': 'error', 'message': 'No sizes provided'}), 400

        conn = get_db_connection()
        cur = conn.cursor()
        size_id = None
        status = None

        for size in sizes:
            size_label = size['size_label']
            stock = size.get('stock', 0)
            threshold = size['threshold']
            status = 'In Stock' if stock > threshold else 'Out of Stock' if stock == 0 else 'Low Stock'

            cur.execute('SELECT size_id FROM sizes WHERE size_label ILIKE %s;', (size_label,))
            size_row = cur.fetchone()
            if size_row:
                size_id = size_row[0]
            else:
                cur.execute('''
                    INSERT INTO sizes (size_label)
                    VALUES (%s)
                    RETURNING size_id;
                ''', (size_label,))
                size_id = cur.fetchone()[0]
            
            # Insert into PRODUCT_COLOR_SIZES
            cur.execute('''
                INSERT INTO product_color_sizes (product_id, color_id, size_id) 
                VALUES (%s, %s, %s);
            ''', (product_id, color_id, size_id))

            # Insert into PRODUCT_STOCK
            cur.execute('''
                INSERT INTO product_stock (product_id, color_id, size_id, stock, threshold, status) 
                VALUES (%s, %s, %s, %s, %s, %s);
            ''', (product_id, color_id, size_id, stock, threshold, status))

        conn.commit()
        cur.close()
        conn.close()

        sizes_list = [
            {
                'size_id': size_id,
                'size_label': row['size_label'],
                'stock': row['stock'],
                'threshold': row['threshold'],
                'status': status
            } for row in sizes
        ]
        print(sizes_list)
        return jsonify({'status': 'success', 'sizes': sizes_list}), 201
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# DELETE /products/:product_id/colors/:color_id/sizes/:size_id
# Delete a size from a specific product color
# Returns success message
# Request format:
# /products/1/colors/1/sizes/1
# Response format:
# {
#     "status": "success"
# }
@products_blueprint.route('/products/<int:product_id>/colors/<int:color_id>/sizes/<int:size_id>', methods=['DELETE'])
def delete_product_color_size(product_id, color_id, size_id):
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        # Delete from PRODUCT_COLOR_SIZES
        cur.execute('''
            DELETE FROM product_color_sizes 
            WHERE product_id = %s AND color_id = %s AND size_id = %s;
        ''', (product_id, color_id, size_id))

        conn.commit()
        cur.close()
        conn.close()

        return jsonify({'status': 'success'}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# -------------------------------------
# 4 - CATEGORIES / BRANDS
# -------------------------------------

# GET /products/categories
# Get all unique product categories
# Returns a list of unique categories
# Requests format:
# /products/categories
# Response format:
# {
#     "status": "success",
#     "categories": [
#         "Category 1",
#         "Category 2",
#         ...
#     ]
# }
@products_blueprint.route('/products/categories', methods=['GET'])
def get_product_categories():
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute('SELECT DISTINCT category FROM products;')
        categories = cur.fetchall()
        cur.close()
        conn.close()

        categories_list = [row[0] for row in categories]
        return jsonify({'status': 'success', 'categories': categories_list}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# GET /products/brands
# Get all unique product brands
# Returns a list of unique brands
# Requests format:
# /products/brands
# Response format:
# {
#     "status": "success",
#     "brands": [
#         "Brand A",
#         "Brand B",
#         ...
#     ]
# }
@products_blueprint.route('/products/brands', methods=['GET'])
def get_product_brands():
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute('SELECT DISTINCT brand FROM products;')
        brands = cur.fetchall()
        cur.close()
        conn.close()

        brands_list = [row[0] for row in brands]
        return jsonify({'status': 'success', 'brands': brands_list}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# GET /products/brands/:brand/products
# Get all products for a specific brand
# Returns a list of products for the specified brand
# Requests format:
# /products/brands/BrandA/products
# Response format:
# {
#     "status": "success",
#     "products": [
#         {
#             "id": 1,
#             "brand": "Brand A",
#             "name": "Product A",
#             "category": "Category 1",
#             "price": 19.99
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products/brands/<string:brand>/products', methods=['GET'])
def get_products_by_brand(brand):
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute('''
            SELECT product_id, brand, name, category, price 
            FROM products 
            WHERE brand ILIKE %s;
        ''', (brand,))
        products = cur.fetchall()
        cur.close()
        conn.close()

        products_list = [
            {
                'id': row[0],
                'brand': row[1],
                'name': row[2],
                'category': row[3],
                'price': float(row[4])
            } for row in products
        ]
        return jsonify({'status': 'success', 'products': products_list}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# GET /products/categories/:category/products
# Get all products for a specific category
# Returns a list of products for the specified category
# Requests format:
# /products/categories/CategoryA/products
# Response format:
# {
#     "status": "success",
#     "products": [
#         {
#             "id": 1,
#             "brand": "Brand A",
#             "name": "Product A",
#             "category": "Category 1",
#             "price": 19.99
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products/categories/<string:category>/products', methods=['GET'])
def get_products_by_category(category):
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute('''
            SELECT product_id, brand, name, category, price 
            FROM products 
            WHERE category ILIKE %s;
        ''', (category,))
        products = cur.fetchall()
        cur.close()
        conn.close()

        products_list = [
            {
                'id': row[0],
                'brand': row[1],
                'name': row[2],
                'category': row[3],
                'price': float(row[4])
            } for row in products
        ]
        return jsonify({'status': 'success', 'products': products_list}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
