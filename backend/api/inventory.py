from flask import Blueprint, request, jsonify
from db import get_db_connection
import ws   # IMPORTANT: use the shared WebSocket module (single runtime state)

inventory_blueprint = Blueprint('inventory', __name__)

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
            return jsonify({
                'status': 'error',
                'message': 'Adjustment is required'
            }), 400

        conn = get_db_connection()
        cur = conn.cursor()

        # Update stock relatively
        cur.execute('''
            UPDATE product_stock
            SET stock = stock + %s
            WHERE product_id = %s
              AND color_id = (
                  SELECT color_id
                  FROM colors
                  WHERE LOWER(color_name) = LOWER(%s)
              )
              AND size_id = (
                  SELECT size_id
                  FROM sizes
                  WHERE LOWER(size_label) = LOWER(%s)
              );
        ''', (adjustment, product_id, color_name, size_label))

        # IMPORTANT: detect if nothing was updated
        if cur.rowcount == 0:
            conn.rollback()
            cur.close()
            conn.close()
            return jsonify({
                'status': 'error',
                'message': 'No matching stock row found (check product_id, color_name, size_label)'
            }), 404

        conn.commit()

        # Fetch updated stock info
        cur.execute('''
            SELECT stock, threshold, status
            FROM product_stock
            WHERE product_id = %s
              AND color_id = (
                  SELECT color_id
                  FROM colors
                  WHERE LOWER(color_name) = LOWER(%s)
              )
              AND size_id = (
                  SELECT size_id
                  FROM sizes
                  WHERE LOWER(size_label) = LOWER(%s)
              );
        ''', (product_id, color_name, size_label))

        stock_info = cur.fetchone()

        cur.close()
        conn.close()

        # Broadcast WebSocket event
        if stock_info:
            ws.broadcast('stock_update', {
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
        return jsonify({
            'status': 'error',
            'message': str(e)
        }), 500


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
        cur.execute('SELECT COALESCE(SUM(stock), 0) FROM product_stock;')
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
        return jsonify({
            'status': 'error',
            'message': str(e)
        }), 500
