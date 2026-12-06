# Entorno

- Salida de `flutter --version`: [resultados/version.txt](resultados/version.txt)
- Computadora y sistema operativo: PENDIENTE
- Teléfono o emulador y versión de Android: PENDIENTE
- Resultado de `flutter doctor` para Android: PENDIENTE
- Captura de la aplicación abierta: [capturas/inicio.png](capturas/inicio.png)

## Comandos ejecutados

```bash
bash herramientas/preparar.sh
flutter devices
flutter run
```

`preparar.sh` ejecuta `flutter create` para las plataformas, `flutter pub get`, `dart format lib test`, `flutter analyze` y `flutter test`.
