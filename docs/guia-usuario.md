# Guía de usuario final

Resumen de las tareas habituales de SV-Cobranza para el personal administrativo. La referencia completa, con capturas y solución de problemas, es el [manual de usuario (PDF)](manual-de-usuario.pdf). La instalación está en [instalacion.md](instalacion.md).

## Primer uso en seis pasos

1. **Abre el programa.** Doble clic en `SV-Cobranza.exe`. Aparece una ventana con ocho pestañas.
2. **Registra a los usuarios.** En **Nuevo Usuario** escribe el nombre, la fecha de ingreso y las condiciones de cobro, y pulsa **Guardar usuario**.
3. **Captura la primera fecha de experiencia.** Solo una vez, en **Usuarios**, sección Recordatorios/Experiencia. Sin ella no se generan cobros de experiencia.
4. **Revisa los cobros.** En **Cobros pendientes** verás, por usuario, lo que se debe en los próximos 30 días y lo vencido.
5. **Registra los pagos.** Abre el nombre del usuario, elige el cobro y pulsa **Pagar**. La app crea el ingreso sola.
6. **Haz un respaldo.** En **Respaldo**, pulsa **Generar respaldo...** y guárdalo en un lugar seguro. Repítelo cada semana.

## Qué pestaña uso para cada tarea

| Quiero... | Pestaña |
|---|---|
| Dar de alta a una persona atendida | Nuevo Usuario |
| Cambiar o borrar los datos de un usuario | Usuarios |
| Capturar o cambiar las fechas de experiencia | Usuarios |
| Cambiar los días de aviso | Usuarios |
| Registrar un ingreso o un egreso | Ingresos / Egresos |
| Ver, pagar o condonar un cobro | Cobros pendientes |
| Ver el aviso de hoy | Cobros pendientes |
| Calcular el balance o exportarlo a Excel | Balance |
| Sacar el reporte de un usuario | Balance |
| Guardar o restaurar una copia de seguridad | Respaldo |
| Saber quién hizo qué y cuándo | Bitácora |

## Cómo funciona, en pocas palabras

- Cada usuario tiene sus condiciones de cobro. Con ellas, la app calcula las fechas y guarda los cobros pendientes.
- Cada vez que abres el programa, completa los cobros de los próximos 30 días. No hay que pedirle nada.
- Al pagar un cobro se crea un ingreso. Los ingresos y los egresos alimentan el balance.
- Todo lo que haces queda anotado en la bitácora.
- Los datos se guardan al instante: no existe un botón de guardar general.

## Qué cobra la app

| Concepto | Cómo se cobra |
|---|---|
| Estancia | Semanal (cada 7 días desde la fecha elegida) o mensual (día del mes elegido) |
| Experiencia | En las fechas del calendario común, cada 28 días |
| Médico y Psicólogo | Con fecha de inicio y recurrencia semanal o mensual. Sin fecha de inicio no se cobra |
| Tiendita | Nunca genera cobro. Se registra a mano en Ingresos |
| Becado | No paga estancia, servicios ni experiencia. Solo puede tener tiendita |

## El aviso diario

Al abrir el programa, una vez al día, aparece la ventana **Cobros por atender**. Puedes volver a verla con **Ver el aviso de hoy** en Cobros pendientes.

| Color | Qué avisa | Cuándo |
|---|---|---|
| Rojo | Cobro vencido | Hasta que se paga o se condona |
| Dorado | Experiencia | Faltan 7 días o menos |
| Azul | Estancia semanal | El día que vence |
| Verde | Estancia mensual | Faltan 3 días o menos |
| Morado / morado claro | Médico / Psicólogo | Según su recurrencia |

## Consejos

- Escribe las fechas como `dd/mm/aaaa` o elígelas con el calendario.
- Escribe los montos solo con números, por ejemplo `800` o `800.50`, sin signo de pesos ni comas.
- Si algo no se puede hacer, la app lo explica en una ventana con un icono rojo. Lee el mensaje: dice qué dato falta.
- Si registraste algo por error, **edítalo** o **cancélalo**. Un movimiento cancelado no cuenta en el balance, pero queda en la bitácora.
- Borrar un usuario no se puede deshacer. Solo un respaldo lo recupera.
- La contraseña del respaldo **no se puede recuperar**. Anótala en un lugar seguro.

## Si algo falla

Consulta el capítulo 13 del [manual de usuario](manual-de-usuario.pdf) (solución de problemas) y el capítulo 14 (preguntas frecuentes). Si es un problema de instalación o de datos, ve a la [guía de administrador](guia-administrador.md).
