import os

from flask import Flask, jsonify
from flask_socketio import emit
from dotenv import load_dotenv
from db import get_db_connection

# Import the socketio instance
from extensions import socketio

# Import blueprints
from api.products import products_blueprint
from api.inventory import inventory_blueprint

# Create Flask app
app = Flask(__name__)

# Initialize extensions
socketio.init_app(app, cors_allowed_origins="*")
# socketio.init_app(
#     app,
#     cors_allowed_origins=[
#         "http://127.0.0.1:5500",
#         "http://localhost:5500",
#         "null"
#     ]
# )


app.register_blueprint(products_blueprint)
app.register_blueprint(inventory_blueprint)

# Load environment
load_dotenv()

# Server port
PORT_NUMBER = int(os.getenv('PORT_NUMBER', 8000))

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

@socketio.on('connect')
def handle_connect():
    print('Client connected')

@socketio.on('disconnect')
def handle_disconnect():
    print('Client disconnected')

@socketio.on('message')
def handle_message(message):
    print('Received message:', message)
    # Broadcast the message back to all clients
    emit('message', 'Hi from backend', broadcast=True)

# ------------------------------------------------------------------

# Run the Flask app
if __name__ == '__main__':
    print(f'Starting server on port {PORT_NUMBER}...')
    # app.run(debug=True, port=PORT_NUMBER)
    socketio.run(app, host='0.0.0.0', port=PORT_NUMBER, debug=True)