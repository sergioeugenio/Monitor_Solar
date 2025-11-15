#!/bin/bash
echo "🧹 Deteniendo servicios..."
docker compose down

echo "📥 Actualizando imágenes..."
docker compose pull

echo "🚀 Iniciando servicios..."
docker compose up -d

echo "🧽 Limpiando imágenes antiguas..."
docker image prune -f

echo "✅ Actualización completada!"
docker compose ps
