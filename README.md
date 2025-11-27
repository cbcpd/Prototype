# Pair Programming Prototype

This repository contains a minimal prototype for a real-time pair-programming web app.

Features:
- Room creation and joining (no auth)
- Real-time collaborative editing via WebSockets
- Mocked AI autocomplete endpoint

Structure:
- backend/ : FastAPI backend with WebSocket support and simple persistence
- frontend/ : Minimal static frontend (index.html) that demonstrates real-time editing

To run:
1. Python backend:
   - `cd backend`
   - `pip install -r requirements.txt`
   - `uvicorn backend.main:app --reload --port 8000`
2. Open `frontend/index.html` in browser. If serving from the same host you can also visit `http://localhost:8000/frontend/index.html`

Notes & Improvements:
- Currently uses SQLite by default for quick demo, but DB layer is SQLModel/SQLAlchemy compatible with Postgres.
- Scaling: in-memory rooms/state means a single process; for multi-process deployment you'd need Redis (pub/sub) or a message broker.
- Conflict resolution: currently last-write-wins. For production you'd use OT or CRDT algorithms.
