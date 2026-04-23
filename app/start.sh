#!/bin/bash

export PYTHONPATH="${PYTHONPATH}:/app/backend"

service ssh restart

npx kill-port 5173 8000 || true

cd /app/frontend && npm run dev -- --host 0.0.0.0 --port 5173 & 
cd /app/backend && uvicorn main:app --host 0.0.0.0 --port 8000 --reload