#!/usr/bin/env bash
# Script de compilación para Render.
# 1) Compila el frontend React (frontend/dist) con llamadas relativas a la API.
# 2) Instala las dependencias del backend.
set -o errexit

echo "==> Compilando el frontend"
cd frontend
npm ci
VITE_API_BASE_URL= npm run build
cd ..

echo "==> Instalando el backend"
pip install --upgrade pip
pip install -r backend/requirements.txt
