# ws.py
import json

clients = set()

def register(ws):
    clients.add(ws)

def unregister(ws):
    clients.discard(ws)

def broadcast(event: str, data: dict):
    payload = json.dumps({
        "event": event,
        "data": data
    })

    for c in list(clients):
        try:
            c.send(payload)
        except Exception:
            clients.discard(c)
