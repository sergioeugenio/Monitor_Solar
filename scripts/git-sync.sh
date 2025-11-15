#!/bin/bash
cd ~/solar-monitor

# Obtener cambios remotos
git fetch origin

# Verificar si hay cambios locales
if git status --porcelain | grep -q "."; then
    echo "📝 Hay cambios locales, sincronizando..."
    git add .
    git commit -m "Auto-sync: $(date '+%Y-%m-%d %H:%M:%S')"
    git pull --rebase origin main
    git push origin main
    echo "✅ Sincronización completada!"
else
    echo "📭 No hay cambios locales que sincronizar"
fi
