#!/usr/bin/env bash
# Genera android/ e ios/ con tu versión de Flutter, instala dependencias y
# guarda los resultados reales de formato, análisis y pruebas.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v flutter >/dev/null || { echo "Flutter no está en el PATH."; exit 1; }
mkdir -p docs/resultados docs/capturas

flutter --version | tee docs/resultados/version.txt

if [ ! -d android ] || [ ! -d ios ]; then
  flutter create --platforms=android,ios --org com.jvisawesome \
    --project-name finanzas_personales .
  # Nombre visible bajo el icono en Android.
  perl -pi -e 's/android:label="[^"]*"/android:label="Mis finanzas"/' \
    android/app/src/main/AndroidManifest.xml
fi

flutter pub get
dart format lib test | tee docs/resultados/format.txt
flutter analyze | tee docs/resultados/analyze.txt
flutter test | tee docs/resultados/test.txt
echo
echo "Listo. Conecta el teléfono y ejecuta: flutter run"
