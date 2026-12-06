# Registro de pruebas manuales

Cada resultado se anota después de ejecutar el caso en el dispositivo indicado en [entorno.md](entorno.md).

| Caso | Acción | Resultado esperado | Resultado real | Fecha | Evidencia |
| --- | --- | --- | --- | --- | --- |
| M01 | Abrir instalación vacía | Ceros y mensajes claros; sin errores | Aprobado. Totales en $0.00, mensajes de estado vacío en las cuatro secciones, sin errores | 06/12/2026 | [m01-vacio.png](capturas/m01-vacio.png) |
| M02 | Registrar ingreso y gasto | Historial y resumen se actualizan | Aprobado. Ingresos $1500.00, gastos $575.00 y balance $925.00 | 06/12/2026 | [inicio.png](capturas/inicio.png) |
| M03 | Introducir vacío, 0, -5, abc y 2.345 | Rechaza cantidades inválidas | Aprobado. Los cinco valores mostraron el mensaje de validación y el formulario no se cerró; -5 y abc se pegaron porque el teclado numérico no los permite | 06/12/2026 | Observado en pantalla |
| M04 | Editar un gasto | Cambian importe y totales; no se duplica | Aprobado. De $85.00 a $90.00: gastos $580.00, balance $920.00 y 4 movimientos, sin duplicado | 06/12/2026 | Observado en pantalla |
| M05 | Cancelar y confirmar eliminación | Conserva al cancelar; borra al confirmar | Aprobado. Al cancelar se conservó; al confirmar, gastos $490.00 y balance $1010.00 | 06/12/2026 | Observado en pantalla |
| M06 | Filtrar por tipo, categoría y texto | Muestra solamente coincidencias del mes | Aprobado. Tipo gasto: 3 resultados; más Alimentación: 1; solo el texto «compra»: 1 | 06/12/2026 | [filtros.png](capturas/filtros.png) |
| M07 | Añadir categoría y repetir su nombre | Guarda la primera; rechaza el duplicado | Aprobado. Mascotas se añadió; «mascotas» se rechazó con «La categoría ya existe» | 06/12/2026 | Observado en pantalla |
| M08 | Definir y superar presupuesto | Calcula disponible/exceso y avisa | Aprobado. Con $600.00: disponible $25.00 y 95.8%. Con $500.00: exceso $75.00, 115.0% y aviso | 06/12/2026 | [presupuesto.png](capturas/presupuesto.png) |
| M09 | Cambiar de mes y de año | No mezcla movimientos ni presupuestos | Aprobado. 2026-11 mostró solo $30.00 y sin presupuesto; 2025-12 apareció vacío | 06/12/2026 | Observado en pantalla |
| M10 | Cerrar proceso y volver a abrir | Conserva movimientos, categoría y presupuesto | Aprobado. Tras cerrar la aplicación desde recientes y reabrirla, siguieron los movimientos, la categoría Mascotas y el presupuesto de $600.00 | 06/12/2026 | [m10-persistencia.png](capturas/m10-persistencia.png) |
| M11 | Activar modo avión y usar la aplicación | Permite consultar, crear, editar y eliminar | Aprobado. En modo avión y sin Wi-Fi se consultó, creó, editó (de $5.00 a $6.00) y eliminó un gasto | 06/12/2026 | Observado en pantalla |
| M12 | Ver reportes sin gastos | Estado vacío; no divide entre cero | Aprobado. Mostró «Registra un gasto para ver la gráfica», sin errores | 06/12/2026 | Observado en pantalla |
| M13 | Abrir teclado en teléfono pequeño | Permite desplazarse hasta Guardar | Aprobado. Con el teclado abierto, el formulario se desplazó hasta mostrar Guardar | 06/12/2026 | [m13-teclado.png](capturas/m13-teclado.png) |
| M14 | Crear y editar con otra fecha | El registro aparece en el mes correspondiente | Aprobado. Un gasto con fecha 15/11/2026 apareció solo en noviembre; al editarlo a 10/12/2026 pasó a diciembre | 06/12/2026 | Observado en pantalla |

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
