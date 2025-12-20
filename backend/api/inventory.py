from flask import Blueprint, request, jsonify
from db import get_db_connection
from extensions import socketio

inventory_blueprint = Blueprint('inventory', __name__)

# -------------------------------------
# 5 - PRODUCT STOCK
# -------------------------------------

# GET /inventory/stock?product_id=&color_id=&size_id=
# Get stock information for a specific product color size
# Returns stock quantity, threshold quantity, and status
# Requests format:
# /inventory/stock?product_id=1&color_id=1&size_id=1
# Response format:
# {
#     "status": "success",
#     "stock_info": {
#         "stock": 50,
#         "threshold": 10,
#         "status": "In Stock"
#     }
# }
@inventory_blueprint.route('/inventory/stock', methods=['GET'])
def get_product_stock():
    try:
        product_id = request.args.get('product_id', type=int)
        color_id = request.args.get('color_id', type=int)
        size_id = request.args.get('size_id', type=int)

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            SELECT stock, threshold, status
            FROM product_stock
            WHERE product_id = %s AND color_id = %s AND size_id = %s;
        ''', (product_id, color_id, size_id))

        stock_info = cur.fetchone()
        cur.close()
        conn.close()

        if stock_info:
            return jsonify({
                'status': 'success',
                'stock_info': {
                    'stock': stock_info[0],
                    'threshold': stock_info[1],
                    'status': stock_info[2]
                }
            }), 200
        else:
            return jsonify({'status': 'error', 'message': 'Stock information not found'}), 404
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# PUT /inventory/stock
# Update stock information for a specific product color size
# Requests format:
# {
#   "product_id": 1,
#   "color_name": "Red",
#   "size_label": "UK 10",
#   "stock": 50
# }
# Response format:
# {
#     "status": "success"
# }
# WebSocket Event Emitted:
# {
#    "event": "stock_update",
#    "data": {
#       "product_id":
#       "color_name": "Red",
#       "size_label": "UK 10",
#       "stock_info": {
#          "stock": 50,
#          "threshold": 10,
#          "status": "In Stock"
#       }
#    }
# }
@inventory_blueprint.route('/inventory/stock', methods=['PUT'])
def update_product_stock():
    try:
        data = request.get_json()
        product_id = data.get('product_id')
        color_name = data.get('color_name')
        size_label = data.get('size_label')
        stock = data.get('stock')

        if stock is None:
            return jsonify({'status': 'error', 'message': 'Stock quantity is required'}), 400

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            UPDATE product_stock
            SET stock = %s
            WHERE product_id = %s AND color_id = (
                SELECT color_id FROM colors WHERE LOWER(color_name) = LOWER(%s)
            ) AND size_id = (
                SELECT size_id FROM sizes WHERE LOWER(size_label) = LOWER(%s)
            );
        ''', (stock, product_id, color_name, size_label))

        conn.commit()

        # Fetch the updated stock info to broadcast
        cur.execute('''
            SELECT stock, threshold, status
            FROM product_stock
            WHERE product_id = %s AND color_id = (
                SELECT color_id FROM colors WHERE LOWER(color_name) = LOWER(%s)
            ) AND size_id = (
                SELECT size_id FROM sizes WHERE LOWER(size_label) = LOWER(%s)
            );
        ''', (product_id, color_name, size_label))
        stock_info = cur.fetchone()
        
        cur.close()
        conn.close()

        # Emit a WebSocket event with the updated stock information
        if stock_info:
            socketio.emit('stock_update', {
                'product_id': product_id,
                'color_name': color_name,
                'size_label': size_label,
                'stock_info': {
                    'stock': stock_info[0],
                    'threshold': stock_info[1],
                    'status': stock_info[2]
                }
            })

        return jsonify({'status': 'success'}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# PUT /inventory/relative
# Update relatively stock information for a specific product color size
# Requests format:
# {
#   "product_id": 1,
#   "color_name": "Red",
#   "size_label": "UK 10",
#   "adjustment": -5
# }
# Response format:
# {
#     "status": "success"
# }
# WebSocket Event Emitted:
# {
#    "event": "stock_update",
#    "data": {
#       "product_id": 1,
#       "color_name": "Red",
#       "size_label": "UK 10",
#       "stock_info": {
#          "stock": 45,
#          "threshold": 10,
#          "status": "In Stock"
#       }
#    }
# }
@inventory_blueprint.route('/inventory/relative', methods=['PUT'])
def update_product_stock_relative():
    try:
        data = request.get_json()
        product_id = data.get('product_id')
        color_name = data.get('color_name')
        size_label = data.get('size_label')
        adjustment = data.get('adjustment')

        if adjustment is None:
            return jsonify({'status': 'error', 'message': 'Adjustment is required'}), 400

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            UPDATE product_stock
            SET stock = stock + %s
            WHERE product_id = %s AND color_id = (
                SELECT color_id FROM colors WHERE LOWER(color_name) = LOWER(%s)
            ) AND size_id = (
                SELECT size_id FROM sizes WHERE LOWER(size_label) = LOWER(%s)
            );
        ''', (adjustment, product_id, color_name, size_label))

        conn.commit()

        # Fetch the updated stock info to broadcast
        cur.execute('''
            SELECT stock, threshold, status
            FROM product_stock
            WHERE product_id = %s AND color_id = (
                SELECT color_id FROM colors WHERE LOWER(color_name) = LOWER(%s)
            ) AND size_id = (
                SELECT size_id FROM sizes WHERE LOWER(size_label) = LOWER(%s)
            );
        ''', (product_id, color_name, size_label))
        stock_info = cur.fetchone()

        cur.close()
        conn.close()
        
        # Emit a WebSocket event with the updated stock information
        if stock_info:
            socketio.emit('stock_update', {
                'product_id': product_id,
                'color_name': color_name,
                'size_label': size_label,
                'stock_info': {
                    'stock': stock_info[0],
                    'threshold': stock_info[1],
                    'status': stock_info[2]
                }
            })

        return jsonify({'status': 'success'}), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# -------------------------------------
# 6 - INVENTORY & ANALYTICS
# -------------------------------------

# GET /inventory/low-stock
# Get all products with stock below threshold
# Returns product ID, brand, model, category, price, color_id, color_name, size_id, size_name
# Requests format:
# /inventory/low-stock
# Response format:
# {
#     "status": "success",
#     "low_stock_products": [
#         {
#             "product_id": 1,
#             "brand": "BrandA",
#             "model": "ProductA",
#             "category": "CategoryA",
#             "price": 19.99,
#             "colors": [
#                 {
#                     "color_id": 1,
#                     "color_name": "Red",
#                     "sizes": [
#                         {
#                             "size_id": 1,
#                             "size_name": "M",
#                             "stock": 5,
#                             "threshold": 10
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
@inventory_blueprint.route('/inventory/low-stock', methods=['GET'])
def get_low_stock_products():
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            SELECT p.product_id, p.brand, p.model, p.category, p.price,
                   ps.color_id, c.color_name AS color_name,
                   ps.size_id, s.size_label AS size_label,
                   ps.stock, ps.threshold
            FROM products p
            JOIN product_stock ps ON p.product_id = ps.product_id
            JOIN colors c ON ps.color_id = c.color_id
            JOIN sizes s ON ps.size_id = s.size_id
            WHERE ps.stock < ps.threshold;
        ''')

        rows = cur.fetchall()
        cur.close()
        conn.close()

        low_stock_products = {}
        for row in rows:
            product_id = row[0]
            if product_id not in low_stock_products:
                low_stock_products[product_id] = {
                    'product_id': product_id,
                    'brand': row[1],
                    'model': row[2],
                    'category': row[3],
                    'price': row[4],
                    'colors': {}
                }
            color_id = row[5]
            if color_id not in low_stock_products[product_id]['colors']:
                low_stock_products[product_id]['colors'][color_id] = {
                    'color_id': color_id,
                    'color_name': row[6],
                    'sizes': []
                }
            low_stock_products[product_id]['colors'][color_id]['sizes'].append({
                'size_id': row[7],
                'size_name': row[8],
                'stock': row[9],
                'threshold': row[10]
            })

        # Convert colors dict to list
        for product in low_stock_products.values():
            product['colors'] = list(product['colors'].values())

        return jsonify({
            'status': 'success',
            'low_stock_products': list(low_stock_products.values())
        }), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# GET /inventory/summary
# Get inventory summary statistics
# Returns total products, total stock quantity, and low stock count
# Requests format:
# /inventory/summary
# Response format:
# {
#     "status": "success",
#     "summary": {
#         "total_products": 100,
#         "total_stock_quantity": 5000,
#         "low_stock_count": 15
#     }
# }
@inventory_blueprint.route('/inventory/summary', methods=['GET'])
def get_inventory_summary():
    try:
        conn = get_db_connection()
        cur = conn.cursor()

        # Total number of products
        cur.execute('SELECT COUNT(*) FROM products;')
        total_model_quantity = cur.fetchone()[0]
        
        # Total stock quantity
        cur.execute('SELECT SUM(stock) FROM product_stock;')
        total_stock_quantity = cur.fetchone()[0]

        # Count of products below threshold
        cur.execute('SELECT COUNT(*) FROM product_stock WHERE stock < threshold;')
        low_stock_count = cur.fetchone()[0]

        cur.close()
        conn.close()

        return jsonify({
            'status': 'success',
            'summary': {
                'total_products': total_model_quantity,
                'total_stock_quantity': total_stock_quantity,
                'low_stock_count': low_stock_count
            }
        }), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
