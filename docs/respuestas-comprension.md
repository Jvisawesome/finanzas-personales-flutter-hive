# Preguntas de comprensión

## Lección 1. ¿Qué necesita internet y qué funciona después sin conexión?

Internet hace falta para descargar Flutter, las herramientas de Android, los paquetes de `flutter pub get` y las dependencias de la primera compilación. Una vez instalada, la aplicación registra, consulta, edita, elimina y calcula sin conexión, porque las cajas Hive están en el teléfono.

## Lección 2. ¿Por qué el importe de un gasto se guarda positivo?

Porque el tipo ya indica si suma o resta. Si el signo también lo indicara, habría dos datos que podrían contradecirse, como un ingreso negativo. Con importes positivos la validación es una sola regla y el balance se calcula como ingresos menos gastos.

## Lección 3. ¿Qué diferencia hay entre `add` y `put`? ¿Por qué no usar `add` al editar?

`add` genera una clave entera nueva y `put` escribe en la clave que recibe. Usar `add` al editar dejaría el registro original y crearía una copia con otra clave, así que los totales contarían ambos.

## Lección 4. ¿Por qué se liberan los controladores en `dispose()`?

Un `TextEditingController` mantiene el texto, la selección y una lista de oyentes. Si la pantalla se cierra sin liberarlo, esos recursos pueden seguir ocupando memoria. `dispose()` es el último momento del ciclo de vida del estado para hacerlo.

## Lección 5. ¿Qué sobrevive al reinicio y qué vuelve a su valor inicial?

Sobreviven los movimientos, las categorías y los presupuestos, que están en Hive. Vuelven a su valor inicial la pestaña, el mes seleccionado, el texto de búsqueda y los filtros de tipo y categoría, que solo existen en memoria.

## Lección 6. ¿Por qué los ingresos no cambian el porcentaje del presupuesto?

El porcentaje es gastos entre límite. El presupuesto es un tope de gasto elegido por el usuario, y ganar más dinero no cambia ni lo gastado ni ese tope.
