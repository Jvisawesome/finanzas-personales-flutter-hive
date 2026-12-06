# Entorno

- Salida de `flutter --version`: [resultados/version.txt](resultados/version.txt)
- Computadora y sistema operativo: MacBook Pro de 16 pulgadas (2021), Apple M1 Pro, 32 GB, macOS Tahoe 26.7.3
- Teléfono o emulador y versión de Android: Samsung Galaxy Z Fold 8 (SM-F971U1), Android 17 (API 37)
- Resultado de `flutter doctor` para Android: sin problemas (Android SDK 36.0.0). El único aviso es Xcode incompleto y CocoaPods ausente, que solo afectan a iOS y macOS; la entrega se probó en Android
- Captura de la aplicación abierta: [capturas/inicio.png](capturas/inicio.png)

## Comandos ejecutados

```bash
bash herramientas/preparar.sh
flutter devices
flutter run
```

`preparar.sh` ejecuta `flutter create` para las plataformas, `flutter pub get`, `dart format lib test`, `flutter analyze` y `flutter test`.
