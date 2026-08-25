# Auditoría de Inventario y Ventas - MiniStore

Este proyecto contiene el script de base de datos y consultas de auditoría con **Outer JOINs** para detectar inconsistencias, productos sin rotación y ventas huérfanas en MiniStore.

---

## Preguntas de Negocio y Análisis Técnico

### 1. ¿Por qué usaste LEFT JOIN para la Consulta 1 y no INNER JOIN? ¿Qué se perdería si usaras INNER JOIN?
Se utilizó **LEFT JOIN** ubicando la tabla `productos` a la izquierda (`FROM productos p LEFT JOIN ventas v`) porque la prioridad del negocio era conservar **el 100% del catálogo de productos**, independientemente de si registraban ventas o no. 

Si hubiéramos utilizado un **INNER JOIN**, la consulta únicamente habría devuelto las filas donde existiera coincidencia en ambas tablas. Esto habría descartado automáticamente los productos `108` (*Hub USB-C 7p*) y `109` (*Parlante Bluetooth*), perdiendo justamente la información clave que solicitaba el negocio: identificar el inventario sin rotación.

---

### 2. ¿Por qué usaste RIGHT JOIN para la Consulta 2? ¿Qué tabla está a la izquierda y cuál a la derecha en tu consulta?
En la Consulta 2:
* **Tabla a la izquierda (`FROM`):** `productos`
* **Tabla a la derecha (`RIGHT JOIN`):** `ventas`

Se utilizó **RIGHT JOIN** porque el objetivo era auditar la tabla de `ventas` (que está a la derecha). Al usar `RIGHT JOIN`, la consulta garantiza traer todas las transacciones registradas en ventas, incluso si no tienen una correspondencia válida en el catálogo de productos, lo que permite detectar errores de carga o corrupción de datos.

---

### 3. ¿Qué representan los valores NULL en cada resultado?
Los valores `NULL` no representan un error técnico en la ejecución, sino que actúan como **indicadores de falta de coincidencia entre las tablas**:

* **`venta_id IS NULL` en Consulta 1:** Indica que el producto existe en el catálogo pero jamás se ha generado una fila en la tabla `ventas` con ese `producto_id`. *Ejemplo:* Para el `producto_id = 108` (*Hub USB-C 7p*), las columnas provenientes de `ventas` devuelven `NULL`, lo que confirma que es un producto sin ventas.
* **`p.producto_id IS NULL` en Consulta 2:** Indica una venta "huérfana". *Ejemplo:* En la `venta_id = 10`, se registró la venta con un `producto_id = 999`. Dado que el ID `999` no existe en la tabla `productos`, los datos del catálogo (`nombre`, `categoria`, `precio`) se completan con `NULL`, alertando un fallo en la integridad referencial.

---

### 4. ¿Cuándo usarías FULL OUTER JOIN en un caso real de negocio?
El **FULL OUTER JOIN** es la herramienta por excelencia para **auditorías integrales de calidad de datos (Data Quality & Reconciliation)**. 

Se utiliza en entornos reales cuando se necesitan cruzar dos fuentes de información independientes donde ambas pueden contener registros incompletos o desalineados sin perder ningún dato de las extremidades. Por ejemplo:
* **Reconciliación bancaria:** Cruzar el extracto del banco contra el libro diario contable de una empresa para ver pagos no registrados en el sistema interno y cargos bancarios desconocidos en una sola vista.
* **Migración de sistemas:** Cruzar la base de datos de un sistema legacy contra el nuevo sistema CRM/ERP para auditar cuáles registros no se migraron correctamente.
