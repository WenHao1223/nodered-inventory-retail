import os

from flask import Flask, request, jsonify
from dotenv import load_dotenv
from db import get_db_connection

# Import blueprints
from api.products import products_blueprint
from api.inventory import inventory_blueprint

# Create Flask app
app = Flask(__name__)
app.register_blueprint(products_blueprint)
app.register_blueprint(inventory_blueprint)

# Load environment
load_dotenv()

# Server port
PORT_NUMBER = int(os.getenv('PORT_NUMBER', 5000))

# Main route
@app.route('/', methods=['GET'])
def index():
    return jsonify({'message': 'Welcome to the Inventory Management API!'})

# Test database connection
@app.route('/test-db', methods=['GET'])
def test_db():
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute('SELECT NOW();')
        result = cur.fetchone()
        cur.close()
        conn.close()
        return jsonify({'status': 'success', 'timestamp': str(result[0])})
    except Exception as e:
        return jsonify({'status': 'error', 'message': str(e)}), 500

# Run the Flask app
if __name__ == '__main__':
    app.run(debug=True, port=PORT_NUMBER)