# Registro de pruebas manuales

Cada resultado se anota después de ejecutar el caso en el dispositivo indicado en [entorno.md](entorno.md).

| Caso | Acción | Resultado esperado | Resultado real | Fecha | Evidencia |
| --- | --- | --- | --- | --- | --- |
| M01 | Abrir instalación vacía | Ceros y mensajes claros; sin errores | PENDIENTE | PENDIENTE | PENDIENTE |
| M02 | Registrar ingreso y gasto | Historial y resumen se actualizan | PENDIENTE | PENDIENTE | PENDIENTE |
| M03 | Introducir vacío, 0, -5, abc y 2.345 | Rechaza cantidades inválidas | PENDIENTE | PENDIENTE | PENDIENTE |
| M04 | Editar un gasto | Cambian importe y totales; no se duplica | PENDIENTE | PENDIENTE | PENDIENTE |
| M05 | Cancelar y confirmar eliminación | Conserva al cancelar; borra al confirmar | PENDIENTE | PENDIENTE | PENDIENTE |
| M06 | Filtrar por tipo, categoría y texto | Muestra solamente coincidencias del mes | PENDIENTE | PENDIENTE | PENDIENTE |
| M07 | Añadir categoría y repetir su nombre | Guarda la primera; rechaza el duplicado | PENDIENTE | PENDIENTE | PENDIENTE |
| M08 | Definir y superar presupuesto | Calcula disponible/exceso y avisa | PENDIENTE | PENDIENTE | PENDIENTE |
| M09 | Cambiar de mes y de año | No mezcla movimientos ni presupuestos | PENDIENTE | PENDIENTE | PENDIENTE |
| M10 | Cerrar proceso y volver a abrir | Conserva movimientos, categoría y presupuesto | PENDIENTE | PENDIENTE | PENDIENTE |
| M11 | Activar modo avión y usar la aplicación | Permite consultar, crear, editar y eliminar | PENDIENTE | PENDIENTE | PENDIENTE |
| M12 | Ver reportes sin gastos | Estado vacío; no divide entre cero | PENDIENTE | PENDIENTE | PENDIENTE |
| M13 | Abrir teclado en teléfono pequeño | Permite desplazarse hasta Guardar | PENDIENTE | PENDIENTE | PENDIENTE |
| M14 | Crear y editar con otra fecha | El registro aparece en el mes correspondiente | PENDIENTE | PENDIENTE | PENDIENTE |

## Datos de prueba

| Tipo | Categoría | Cantidad | Periodo |
| --- | --- | --- | --- |
| Ingreso | Salario | 1500.00 | Mes elegido |
| Gasto | Alimentación | 85.00 | Mes elegido |
| Gasto | Transporte | 40.00 | Mes elegido |
| Gasto | Vivienda | 450.00 | Mes elegido |
| Gasto | Transporte | 30.00 | Mes anterior |

Con un presupuesto de $600.00 se espera: gastos $575.00, balance $925.00, disponible $25.00 y 95.8% utilizado. Por categoría: Alimentación 14.8%, Transporte 7.0% y Vivienda 78.3%. La diferencia con el mes anterior es $545.00.

Al cambiar Alimentación a $90.00, los gastos son $580.00 y el balance $920.00. Al eliminar ese movimiento, quedan en $490.00 y $1010.00.
