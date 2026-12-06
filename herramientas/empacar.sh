#!/usr/bin/env bash
# Crea el ZIP de entrega con el contenido exacto de la etiqueta v1.0.0.
set -euo pipefail
cd "$(dirname "$0")/.."
tag="${1:-v1.0.0}"
zip="../JosephNieves_MisFinanzas_$tag.zip"
git rev-parse -q --verify "refs/tags/$tag" >/dev/null || {
  echo "Falta la etiqueta $tag (git tag -a $tag -m \"Entrega del proyecto\")."; exit 1; }

problems=0
for path in android ios pubspec.lock .gitignore README.md \
  docs/resultados/test.txt docs/resultados/analyze.txt \
  docs/capturas/inicio.png docs/capturas/formulario.png \
  docs/capturas/filtros.png docs/capturas/presupuesto.png \
  docs/capturas/reportes.png; do
  git cat-file -e "$tag:$path" 2>/dev/null || { echo "Falta en $tag: $path"; problems=1; }
done
if git grep -n "PENDIENTE" "$tag" -- README.md docs; then
  echo "Completa los campos PENDIENTE anteriores."; problems=1
fi
[ "$problems" -eq 0 ] || { echo "No se creó el ZIP."; exit 1; }

git archive --format=zip --prefix=finanzas_personales/ -o "$zip" "$tag"
echo "ZIP creado: $(cd .. && pwd)/$(basename "$zip")"
