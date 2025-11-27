#!/bin/bash
echo "Starting uvicorn on port 8000..."
uvicorn backend.main:app --reload --port 8000
