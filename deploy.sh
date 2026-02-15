#!/bin/bash
set -e

PROJECT_DIR="/root/apex-tech/projects/Notehub"
BACKEND_DIR="$PROJECT_DIR/backend"
FRONTEND_DIR="$PROJECT_DIR/frontend"
FRONTEND_DEST="/var/www/notehub.autostacks.com"

echo "=== Deploying NoteHub ==="

# Backend
echo "[1/4] Backend: install deps + migrate + collectstatic..."
cd "$BACKEND_DIR"
source venv/bin/activate
pip install -q -r requirements.txt
python manage.py migrate --noinput
python manage.py collectstatic --noinput
pm2 restart notehub-backend

# Frontend
echo "[2/4] Frontend: install deps + build + deploy..."
cd "$FRONTEND_DIR"
npm install --silent
npx vite build
cp -r dist/* "$FRONTEND_DEST/"

# Git
echo "[3/4] Pushing to GitHub..."
cd "$PROJECT_DIR"
git add -A
git diff --cached --quiet && echo "No changes to commit." || git commit -m "deploy: $(date '+%Y-%m-%d %H:%M')" && git push origin main

echo "[4/4] Done! Live at https://notehub.autostacks.com"
