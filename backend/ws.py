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

    dead = []
    for c in clients:
        try:
            c.send(payload)
        except Exception:
            dead.append(c)

    for c in dead:
        clients.discard(c)
