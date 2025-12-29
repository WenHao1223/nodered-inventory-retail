from flask import Blueprint, request, jsonify
from db import get_db_connection
from ws import broadcast

products_blueprint = Blueprint('products', __name__)

# GET /products
# List all products with basic details
# Returns product ID, brand, model, category, and price
# Requests format:
# /products
# Response format:
# {
#     "status": "success",
#     "products": [
#         {
#             "id": 1,
#             "brand": "Brand A",
#             "model": "Product A",
#             "category": "Category 1",
#             "price": 19.99,
#             "description": "Detailed description of Product A",
#             "categories": [
#                 "Category 1",
#                 "Category 2",
#                 ...
#             ],
#             "colors": [
#                 {
#                     "color_name": "Red",
#                     "sizes": [
#                         {8 Stock"
#                         },
#                         ...
#                     ]
#                 },
#                 ...
#             ]
#         },
#         ...
#     ]
# }
@products_blueprint.route('/products', methods=['GET'])
def get_products():
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        # Fetch products with their colors, sizes, and stock info
        cur.execute('''
            SELECT 
                p.product_id, p.brand, p.model, p.category, p.price, p.description,
                c.color_id, c.color_name,
                s.size_id, s.size_label, ps.stock, ps.threshold, ps.status
            FROM products p
            LEFT JOIN product_colors pc ON p.product_id = pc.product_id
            LEFT JOIN colors c ON pc.color_id = c.color_id
            LEFT JOIN product_stock ps ON p.product_id = ps.product_id AND c.color_id = ps.color_id
            LEFT JOIN sizes s ON ps.size_id = s.size_id
            ORDER BY p.product_id, c.color_id, s.size_id;
        ''')

        rows = cur.fetchall()
        cur.close()
        conn.close()

        products_map = {}
        for row in rows:
            p_id = row[0]
            if p_id not in products_map:
                products_map[p_id] = {
                    'id': p_id,
                    'brand': row[1],
                    'model': row[2],
                    'category': row[3],
                    'price': float(row[4]),
                    'description': row[5],
                    'colors': {}
                }
            
            c_id = row[6]
            if c_id:
                if c_id not in products_map[p_id]['colors']:
                    products_map[p_id]['colors'][c_id] = {
                        'color_name': row[7],
                        'sizes': []
                    }
                
                s_id = row[8]
                if s_id:
                    products_map[p_id]['colors'][c_id]['sizes'].append({
                        'size_label': row[9],
                        'stock': row[10],
                        'threshold': row[11],
                        'status': row[12]
                    })

        products_list = []
        for p_data in products_map.values():
            p_data['colors'] = list(p_data['colors'].values())
            products_list.append(p_data)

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
#     "model": "Product A",
#     "category": "Category 1",
#     "price": 19.99,
#     "description": "Detailed description of Product A",
#     "colors": [
#         {
#             "color_name": "Red",
#             "sizes": [
#                 {
#                     "size_label": "UK 3.5",
#                     "stock": 50,
#                     "threshold": 5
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
        model = data.get('model')
        category = data.get('category')
        price = data.get('price')
        description = data.get('description')

        # PRODUCT_COLORS table fields
        colors = data.get('colors')

        # Validate required fields
        if not all([brand, model, category, price, description]):
            return jsonify({'status': 'error', 'message': 'Missing required fields'}), 400

        conn = get_db_connection()
        cur = conn.cursor()

        # Check if product with same brand, model, color, and size exists (case-insensitive)
        for color in colors or []:
            color_name = color.get('color_name')
            for size in color.get('sizes', []):
                size_label = size.get('size_label')
                cur.execute(
                    '''
                    SELECT p.product_id
                    FROM products p
                    JOIN product_colors pc ON p.product_id = pc.product_id
                    JOIN colors c ON pc.color_id = c.color_id
                    JOIN product_color_sizes pcs ON pcs.product_id = p.product_id AND pcs.color_id = pc.color_id
                    JOIN sizes s ON pcs.size_id = s.size_id
                    WHERE LOWER(TRIM(p.brand)) = LOWER(TRIM(%s))
                      AND LOWER(TRIM(p.model)) = LOWER(TRIM(%s))
                      AND LOWER(TRIM(c.color_name)) = LOWER(TRIM(%s))
                      AND LOWER(TRIM(s.size_label)) = LOWER(TRIM(%s))
                    LIMIT 1;
                    ''',
                    (brand, model, color_name, size_label),
                )
                if cur.fetchone():
                    return (
                        jsonify(
                            {
                                'status': 'error',
                                'message': f'Product with brand "{brand}", model "{model}", color "{color_name}", and size "{size_label}" already exists',
                            }
                        ),
                        409,
                    )

        # Check for existing brand and category to maintain casing consistency
        cur.execute('SELECT DISTINCT brand FROM products WHERE brand ILIKE %s;', (brand,))
        existing_brand = cur.fetchone()
        if existing_brand:
            brand = existing_brand[0]

        cur.execute('SELECT DISTINCT category FROM products WHERE category ILIKE %s;', (category,))
        existing_category = cur.fetchone()
        if existing_category:
            category = existing_category[0]

        # Check if product already exists (same brand and model)
        cur.execute('''
            SELECT product_id
            FROM products
            WHERE LOWER(TRIM(brand)) = LOWER(TRIM(%s))
              AND LOWER(TRIM(model)) = LOWER(TRIM(%s));
        ''', (brand, model))
        result = cur.fetchone()
        
        if result:
            product_id = result[0]
        else:
            # Insert new product
            cur.execute('''
                INSERT INTO products (brand, model, category, price, description) 
                VALUES (%s, %s, %s, %s, %s) 
                RETURNING product_id;
            ''', (brand, model, category, price, description))
            product_id = cur.fetchone()[0]

        for color in colors:
            color_name = color['color_name']
            sizes = color['sizes']

            # Get or create color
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

            # Check if product_color combination exists
            cur.execute('''
                SELECT 1 FROM product_colors
                WHERE product_id = %s AND color_id = %s;
            ''', (product_id, color_id))
            
            if not cur.fetchone():
                # Insert into PRODUCT_COLORS only if it doesn't exist
                cur.execute('''
                    INSERT INTO product_colors (product_id, color_id) 
                    VALUES (%s, %s);
                ''', (product_id, color_id))

            for size in sizes:
                size_label = size['size_label']
                stock = size.get('stock', 0)
                threshold = size['threshold']
                status = 'In Stock' if stock > threshold else 'Out of Stock' if stock == 0 else 'Low Stock'

                # Get or create size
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
                
                # Check if product_color_size combination exists
                cur.execute('''
                    SELECT 1 FROM product_color_sizes
                    WHERE product_id = %s AND color_id = %s AND size_id = %s;
                ''', (product_id, color_id, size_id))
                
                if not cur.fetchone():
                    # Insert into PRODUCT_COLOR_SIZES only if it doesn't exist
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

        # Broadcast product creation / update to Node-RED dashboards
        broadcast("product_update", {
            "product_id": product_id,
            "brand": brand,
            "model": model,
            "category": category
        })

        return jsonify({'status': 'success', 'product_id': product_id}), 201
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
