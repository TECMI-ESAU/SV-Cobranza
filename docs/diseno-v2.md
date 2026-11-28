# Diseño v2.0 — Rediseño del flujo de usuario (SV-Cobranza)

**Origen:** segunda reunión con el cliente, donde se mostró el prototipo (v1.0.1). En esa reunión se pidió cambiar el flujo: el sistema debe partir del **registro de cada usuario atendido** y generar solo los cobros. Este documento recoge lo acordado, pregunta por pregunta, antes de escribir código.

**Estado:** diseño aprobado por el responsable del proyecto el 27/11/2026.

## 1. Alcance
- Interfaz en **JavaFX** (reemplaza Swing). Servicios y base de datos se conservan y se amplían.
- Español (México) en toda la interfaz y la documentación.
- Paleta tomada del logo (verde olivo `#506030`, morado `#9060A0`, dorado). Azul y rojo solo funcionales (información, errores, "Vencido"). El logo **no se publica**: vive en `Fase 3\Recursos\` y está en `.gitignore`; la app lo muestra si el archivo existe.
- Base de datos desde cero (la app no se había desplegado). El formato de respaldo pasa a la versión 2, sin compatibilidad con la 1.
- `master` queda en v1.0.1 hasta que el responsable valide la v2.0.

## 2. Pestañas
Nuevo Usuario · Usuarios · Ingresos · Egresos · Cobros pendientes · Balance · Respaldo · Bitácora.

## 3. Modelo de datos
| Tabla | Contenido |
|---|---|
| `usuario_atendido` | nombre, fecha de ingreso, esquema de internamiento (texto libre), becado, frecuencia de estancia (**semanal o mensual**, una sola), monto de estancia, fecha base (semanal) o día del mes (mensual, 1 por defecto), experiencia (sí/no y monto), monto de tiendita (referencia) |
| `servicio_usuario` | **Médico y/o Psicólogo**: monto, fecha de inicio (en blanco = sin cobro), recurrencia (semanal o mensual) |
| `experiencia_fecha` | calendario **global** de 12 fechas cada 28 días; al editar una, las siguientes se recorren a 28 días de la nueva y las anteriores no cambian |
| `pendiente` | solo cobros de usuarios; estado Pendiente, Pagado o Condonado; motivo de condonación |
| `configuracion` | días de aviso (7 experiencia, 3 mensual) y fecha del último aviso mostrado |
| `movimiento` | el usuario se guarda también como texto, para conservar el historial al borrar al usuario |

Categorías de ingreso: Pago semanal, Pago mensual, Médico, Psicólogo, Tiendita, Experiencia, Otros.
Categorías de egreso: Nóminas, Renta, Luz, Internet, Abasto, Donación a usuario, Otros. Se quita "Proveedor"; la descripción es opcional.

## 4. Reglas de negocio
1. **Becado:** no se piden estancia, Médico, Psicólogo ni Experiencia. Solo puede tener monto de tiendita.
2. **Tiendita:** monto voluntario de la familia; nunca genera cobro ni recordatorio. Se registra en Ingresos a nombre del usuario. En un becado puede ser una donación de la asociación, que se registra como egreso en "Donación a usuario".
3. **Estancia:** semanal (cada 7 días desde la fecha elegida) o mensual (día del mes elegido, 1 por defecto; si el mes no lo tiene, el último día).
4. **Médico y Psicólogo:** con fecha de inicio y recurrencia semanal o mensual. Sin fecha no se crea cobro.
5. **Experiencia:** se cobra en las fechas del calendario global posteriores o iguales a la fecha de ingreso del usuario.
6. **Generación automática:** los cobros de los próximos 30 días (según la fecha del sistema) se crean y guardan solos al abrir la app y al crear o editar un usuario, sin duplicados. Si la app estuvo cerrada, los que cayeron mientras tanto quedan **vencidos** con su fecha calculada. Los cobros se generan desde que se registra al usuario; lo anterior se captura a mano en Ingresos.
7. **Cambios:** al editar frecuencia, fechas o montos se reemplazan los pendientes y se conservan los pagados y condonados. El nuevo monto aplica a los cobros futuros.
8. **Pagar:** diálogo con fecha (hoy por defecto), forma de pago y monto editable; crea el ingreso con el nombre del usuario y el concepto. Si se captura un ingreso que coincide con un cobro, la app pregunta si lo liquida.
9. **Condonar:** pasa a Condonado, no genera ingreso ni recordatorio, queda en bitácora con usuario, monto y motivo (opcional). Se puede revertir.
10. **Borrar usuario:** con confirmación; elimina al usuario y sus cobros pendientes. Los ingresos ya pagados se conservan.
11. **Fechas pasadas:** Ingresos y Egresos aceptan cualquier fecha, y se pueden editar y cancelar para corregir errores.
12. **Egresos:** categoría, cantidad, fecha y descripción opcional. Balance resultante = ingresos − egresos dentro de un rango Desde–Hasta.
13. **Selector de usuario:** todo campo que pide un usuario es un menú con los usuarios registrados.

## 5. Recordatorios
Ventana emergente **una vez al día** al abrir la app, con la instrucción de que se puede consultar de nuevo con el botón de la pestaña Cobros pendientes.

| Concepto | Aparece cuando | Color |
|---|---|---|
| Experiencia | faltan 7 días o menos y no se pagó | dorado |
| Pago semanal | la fecha ya pasó y no se pagó | azul |
| Pago mensual | faltan 3 días o menos, y ya venció | verde |
| Médico / Psicólogo | regla de su recurrencia | morado / morado claro |
| Vencido | cualquier cobro vencido | rojo |

Los días de aviso son configurables (sección "Recordatorios" en Usuarios). Los vencidos siguen visibles hasta pagarse o condonarse.

## 6. Cobros pendientes
Un renglón plegable por usuario con sus cobros de los próximos 30 días (más los vencidos). Sin proveedores ni pagos por pagar.

## 7. Ramas
1. `feature/v2-modelo-usuarios` · 2. `feature/v2-cobros-automaticos` · 3. `feature/v2-recordatorios` · 4. `feature/v2-javafx-base` · 5. `feature/v2-ui-usuarios` · 6. `feature/v2-ui-movimientos-cobros` · 7. `feature/v2-ui-balance-respaldo-bitacora` · 8. `docs/v2`.
Milestone **v2.0**; una rama por bloque, con pull request a `develop`.
