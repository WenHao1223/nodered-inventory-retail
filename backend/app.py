import os

from flask import Flask, request, jsonify
from dotenv import load_dotenv
from db import get_db_connection

app = Flask(__name__)

# Load environment
load_dotenv()

# Server port
PORT_NUMBER = int(os.getenv('PORT_NUMBER', 5000))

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