import os
from flask import Flask, jsonify, request
from flask_sock import Sock
from dotenv import load_dotenv

import ws
from db import get_db_connection

# Import blueprints
from api.products import products_blueprint
from api.inventory import inventory_blueprint

# --------------------------------------------------
# Flask App
# --------------------------------------------------
app = Flask(__name__)
app.config["SECRET_KEY"] = "dev-secret"

sock = Sock(app)

# Register APIs
app.register_blueprint(products_blueprint)
app.register_blueprint(inventory_blueprint)

# Load environment
load_dotenv()
PORT_NUMBER = int(os.getenv("PORT_NUMBER", 8000))

# --------------------------------------------------
# Routes
# --------------------------------------------------
@app.route("/", methods=["GET"])
def index():
    return jsonify({"message": "Welcome to the Inventory Management API!"})

@app.route("/test-db", methods=["GET"])
def test_db():
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute("SELECT NOW();")
        result = cur.fetchone()
        cur.close()
        conn.close()
        return jsonify({"status": "success", "timestamp": str(result[0])})
    except Exception as e:
        return jsonify({"status": "error", "message": str(e)}), 500

# --------------------------------------------------
# Pure WebSocket endpoint (Node-RED compatible)
# --------------------------------------------------
@sock.route("/ws")
def websocket(ws_conn):
    ws.register(ws_conn)
    print(f"WebSocket client connected. total={len(ws.clients)}")

    try:
        while True:
            msg = ws_conn.receive()
            if msg is None:
                break

            # Optional: reply/ack so you can see it in Node-RED if you send something
            ws_conn.send('{"event":"ack","data":"connected"}')

    finally:
        ws.unregister(ws_conn)
        print(f"WebSocket client disconnected. total={len(ws.clients)}")

# --------------------------------------------------
# Example trigger for Node-RED testing
# --------------------------------------------------
@app.route("/push-test", methods=["POST"])
def push_test():
    data = request.json or {"msg": "test"}
    ws.broadcast("stock_update", data)   # ✅ use the shared ws.py broadcaster
    return jsonify({"status": "sent", "data": data})

# --------------------------------------------------
# Run
# --------------------------------------------------
if __name__ == "__main__":
    print(f"Starting server on port {PORT_NUMBER} (Pure WebSocket)...")
    app.run(host="0.0.0.0", port=PORT_NUMBER, debug=True)
