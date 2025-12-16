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
#   "color_id": 1,
#   "size_id": 1,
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
#       "color_id": 1,
#       "size_id": 1,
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
        color_id = data.get('color_id')
        size_id = data.get('size_id')
        stock = data.get('stock')

        if stock is None:
            return jsonify({'status': 'error', 'message': 'Stock quantity is required'}), 400

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            UPDATE product_stock
            SET stock = %s
            WHERE product_id = %s AND color_id = %s AND size_id = %s;
        ''', (stock, product_id, color_id, size_id))

        conn.commit()

        # Fetch the updated stock info to broadcast
        cur.execute('''
            SELECT stock, threshold, status
            FROM product_stock
            WHERE product_id = %s AND color_id = %s AND size_id = %s;
        ''', (product_id, color_id, size_id))
        stock_info = cur.fetchone()
        
        cur.close()
        conn.close()

        # Emit a WebSocket event with the updated stock information
        if stock_info:
            socketio.emit('stock_update', {
                'product_id': product_id,
                'color_id': color_id,
                'size_id': size_id,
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
#   "color_id": 1,
#   "size_id": 1,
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
#       "color_id": 1,
#       "size_id": 1,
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
        color_id = data.get('color_id')
        size_id = data.get('size_id')
        adjustment = data.get('adjustment')

        if adjustment is None:
            return jsonify({'status': 'error', 'message': 'Adjustment is required'}), 400

        conn = get_db_connection()
        cur = conn.cursor()

        cur.execute('''
            UPDATE product_stock
            SET stock = stock + %s
            WHERE product_id = %s AND color_id = %s AND size_id = %s;
        ''', (adjustment, product_id, color_id, size_id))

        conn.commit()

        # Fetch the updated stock info to broadcast
        cur.execute('''
            SELECT stock, threshold, status
            FROM product_stock
            WHERE product_id = %s AND color_id = %s AND size_id = %s;
        ''', (product_id, color_id, size_id))
        stock_info = cur.fetchone()

        cur.close()
        conn.close()
        
        # Emit a WebSocket event with the updated stock information
        if stock_info:
            socketio.emit('stock_update', {
                'product_id': product_id,
                'color_id': color_id,
                'size_id': size_id,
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
# Returns product ID, brand, name, category, and price
# Requests format:
# /inventory/low-stock
# Response format:
# {
#     "status": "success",
#     "low_stock_products": [
#         {
#             "product_id": 1,
#             "brand": "BrandA",
#             "name": "ProductA",
#             "category": "CategoryA",
#             "price": 19.99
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
            SELECT DISTINCT p.product_id, p.brand, p.name, p.category, p.price
            FROM products p
            JOIN product_stock ps ON p.product_id = ps.product_id
            WHERE ps.stock < ps.threshold;
        ''')

        low_stock_products = cur.fetchall()
        cur.close()
        conn.close()

        products_list = []
        for product in low_stock_products:
            products_list.append({
                'product_id': product[0],
                'brand': product[1],
                'name': product[2],
                'category': product[3],
                'price': float(product[4])
            })

        return jsonify({
            'status': 'success',
            'low_stock_products': products_list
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
        total_products = cur.fetchone()[0]
        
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
                'total_products': total_products,
                'total_stock_quantity': total_stock_quantity,
                'low_stock_count': low_stock_count
            }
        }), 200
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500
