
#!/usr/bin/env bash

set -euo pipefail

echo "Iniciando sincronizacion con GitHub..."

# Obtener la rama actual
BRANCH=$(git branch --show-current)

# Descargar informacion del repositorio
git fetch origin

# Actualizar si la rama ya existe en GitHub
if git ls-remote --exit-code --heads origin "$BRANCH" >/dev/null 2>&1; then
    echo "Actualizando proyecto..."
    git pull --rebase origin "$BRANCH"
fi

# Preparar cambios
git add -A

# Crear commit solamente si existen cambios
if ! git diff --cached --quiet; then
    git commit -m "chore: actualizacion automatica"
else
    echo "No hay cambios para guardar."
fi

# Subir cambios
git push -u origin "$BRANCH"

echo "Sincronizacion completada correctamente."
