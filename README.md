# Mis finanzas

Aplicación móvil para registrar ingresos y gastos, consultar movimientos, definir un presupuesto mensual y analizar los gastos por categoría. Los datos se guardan en el dispositivo con Hive.

- Autor: Joseph Nieves Rodriguez
- Curso: COMP2850 Mobile Computing, Universidad Interamericana de Puerto Rico, Recinto de Arecibo
- Propósito: proyecto educativo individual para practicar formularios, CRUD, persistencia local y pruebas con Flutter

## Entrega

- Video de presentación: [YouTube](https://www.youtube.com/watch?v=N93yw9C7tcE)
- Versión evaluable: [v1.0.0](https://github.com/Jvisawesome/finanzas-personales-flutter-hive/tree/v1.0.0)

## Funciones

| Sección | Qué hace |
| --- | --- |
| Inicio | Muestra ingresos, gastos, balance y los últimos cinco movimientos del mes |
| Historial | Busca por descripción o categoría, filtra por tipo y categoría, edita y elimina |
| Presupuesto | Guarda un límite por mes y muestra lo gastado, lo disponible o el exceso |
| Reportes | Dibuja barras de gasto por categoría y compara con el mes anterior |
| Formulario | Crea o edita un movimiento con tipo, cantidad, categoría, fecha y descripción |

## Reglas de negocio

- Usa una sola moneda, USD.
- Acepta cantidades positivas con hasta dos decimales, con punto o coma decimal y sin separadores de miles.
- Guarda el dinero como centavos enteros: `$12.35` se almacena como `1235`.
- El importe siempre es positivo; el tipo (`ingreso` o `gasto`) determina su efecto.
- El balance es el del mes seleccionado, no un saldo bancario.
- Los ingresos no consumen presupuesto. Superar el límite produce un aviso, pero no bloquea el registro.
- Las categorías se pueden añadir, pero no renombrar ni eliminar. `Todas` está reservado para el filtro.
- Eliminar requiere confirmación y editar conserva el identificador.

## Requisitos y plataforma probada

- Flutter estable 3.35 o posterior. La versión usada está en [docs/resultados/version.txt](docs/resultados/version.txt).
- Plataforma y dispositivo probados: Samsung Galaxy Z Fold 8 (SM-F971U1), Android 17 (API 37)

## Instalación

```bash
git clone https://github.com/Jvisawesome/finanzas-personales-flutter-hive.git
cd finanzas-personales-flutter-hive
flutter pub get
flutter run
```

## Estructura

```text
lib/
  main.dart            Inicia Hive, abre las cajas y lanza la aplicación
  domain.dart          Modelo Movement y cálculos puros, sin Flutter ni Hive
  store.dart           FinanceStore: único punto que escribe en Hive
  home.dart            Navegación, Inicio, Historial, Presupuesto y Reportes
  movement_form.dart   Formulario para crear y editar
test/
  domain_test.dart     Dinero, filtros, totales y conversión de mapas
  store_test.dart      CRUD, reapertura de Hive y categorías
  widget_test.dart     Registro, edición y buscador desde la interfaz
docs/                  Bocetos, historias, entorno, pruebas, respuestas y reflexión
herramientas/          Scripts para verificar el proyecto y crear el ZIP
android/, ios/         Plataformas generadas por Flutter
```

El flujo es: interfaz → `FinanceStore` → cajas Hive → notificación de cambios → interfaz.

### Cajas Hive

| Caja | Contenido |
| --- | --- |
| `movements_v1` | Clave entera autogenerada → mapa del movimiento |
| `settings_v1` | `categories` → lista de texto; `budget:AAAA-MM` → centavos enteros |

## Verificación

```bash
flutter analyze
flutter test
```

`herramientas/preparar.sh` ejecuta esos comandos y guarda la salida sin modificar:

- [Análisis](docs/resultados/analyze.txt)
- [Pruebas automatizadas](docs/resultados/test.txt)
- [Pruebas manuales M01–M14](docs/pruebas-manuales.md)

## Capturas

| Inicio | Formulario | Filtros | Presupuesto | Reportes |
| --- | --- | --- | --- | --- |
| ![Inicio](docs/capturas/inicio.png) | ![Formulario](docs/capturas/formulario.png) | ![Filtros](docs/capturas/filtros.png) | ![Presupuesto](docs/capturas/presupuesto.png) | ![Reportes](docs/capturas/reportes.png) |

Todos los datos mostrados son ficticios.

## Limitaciones y mejoras futuras

- No hay sincronización, respaldo ni cifrado; desinstalar puede borrar los datos.
- El calendario aparece en inglés porque no se añadieron las localizaciones de Flutter.
- Mejoras posibles: exportar e importar un archivo de respaldo, gastos recurrentes y presupuestos por categoría.

## Créditos y fuentes

- El código parte de la implementación de referencia incluida en el anexo del tutorial del curso, *Tutorial de finanzas personales con Flutter y Hive*.
- Cambios sobre la referencia: el buscador conserva su texto al cambiar de pestaña, la barra y el aviso cambian de color al exceder el presupuesto, el formulario tiene más separación y hay dos pruebas adicionales.
- Se utilizó Claude (Anthropic) como ayuda para integrar el código, proponer esos cambios y preparar los scripts y la documentación.
- [Documentación de Flutter](https://docs.flutter.dev), [Hive](https://pub.dev/packages/hive) y [hive_flutter](https://pub.dev/packages/hive_flutter).
