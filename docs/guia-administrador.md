# Guía de administrador

Para quien instala y mantiene SV-Cobranza en el equipo de la asociación. El uso diario está en la [guía de usuario](guia-usuario.md) y en el [manual de usuario](manual-de-usuario.pdf).

## 1. Dónde viven los datos

| Qué | Dónde |
|---|---|
| Programa | Carpeta `SV-Cobranza` (por ejemplo `C:\SV-Cobranza`) |
| Datos | `C:\Users\<usuario>\SV-Cobranza-datos` |
| Base de datos | Archivo `.mv.db` en la carpeta de datos, **cifrado con AES** |
| Clave de cifrado | `clave.key` en la misma carpeta de datos |

- Cada **usuario de Windows** tiene su propia carpeta de datos. Si la app se abre con otra sesión de Windows, empieza vacía.
- La carpeta de datos es independiente de la del programa: actualizar o mover el programa no borra los datos.
- La clave se genera al azar la primera vez. **Sin `clave.key` la base no se puede abrir**, y no hay forma de recuperarla. Por eso importa el respaldo.

## 2. Respaldo y restauración

El respaldo es un archivo `.svr` cifrado con una contraseña de al menos 4 caracteres. Guarda usuarios, servicios, cobros, ingresos, egresos, el calendario de experiencia, los días de aviso y la bitácora.

### Recomendaciones

- Genera un respaldo **al final de cada semana** y antes de cualquier actualización.
- Guárdalo **fuera del equipo** (memoria USB o nube de la asociación).
- Anota la contraseña por separado. **No se puede recuperar**: si se pierde, el respaldo no se abre.

### Generar

Pestaña **Respaldo**, **Generar respaldo...**, elegir carpeta y contraseña. El nombre propuesto es `respaldo-AAAA-MM-DD.svr`.

### Restaurar

Pestaña **Respaldo**, **Restaurar respaldo...**, elegir el `.svr` y escribir la contraseña. Restaurar **reemplaza todos los datos actuales**. Si hay dudas, genera antes un respaldo de la situación actual.

## 3. Llevar los datos a otro equipo

1. En el equipo de origen, genera un respaldo y copia el `.svr` al otro equipo.
2. En el equipo de destino, copia la carpeta del programa y ábrelo. Empieza vacío.
3. Restaura el respaldo con su contraseña.
4. Revisa usuarios, ingresos, egresos, cobros, calendario de experiencia y bitácora, y confirma que los días de aviso siguen en 7 y 3.

## 4. Configuración que administras

| Ajuste | Dónde | Valor por defecto |
|---|---|---|
| Días de aviso de experiencia | Usuarios, sección Recordatorios/Experiencia | 7 |
| Días de aviso de cobros mensuales | Usuarios, sección Recordatorios/Experiencia | 3 |
| Calendario de experiencia | Usuarios, sección Recordatorios/Experiencia | Vacío hasta capturar la primera fecha |

El calendario de experiencia se captura **una sola vez**. Sin la primera fecha no se generan cobros de experiencia.

## 5. Validar la instalación

Haz esta prueba corta después de instalar o actualizar:

1. Abre `SV-Cobranza.exe`. Deben verse **8 pestañas**: Nuevo Usuario, Usuarios, Ingresos, Egresos, Cobros pendientes, Balance, Respaldo y Bitácora.
2. En la carpeta `SV-Cobranza-datos` deben existir el archivo `.mv.db` y `clave.key`.
3. Registra un usuario de prueba, cierra la app y ábrela de nuevo: el usuario debe seguir ahí.
4. Genera un respaldo con la contraseña `demo1234` y abre el `.svr` con el Bloc de notas: debe verse ilegible.
5. Borra el usuario de prueba.

Para una validación completa por bloques, con resultados esperados paso a paso, se usa un guion de prueba. Cubre los 14 bloques de la aplicación: arranque, calendario, usuarios, cobros, pagos, ingresos, egresos, balance, bitácora, respaldo, cobros vencidos, seguridad e instalación sin Java.

## 6. Recuperación ante fallas

| Situación | Qué hacer |
|---|---|
| Se abre vacía | Revisa que sea el mismo usuario de Windows de siempre. Si es un equipo nuevo, restaura un respaldo |
| «No se pudo abrir la base de datos...» | Falta o cambió `clave.key`. Restaura el `clave.key` original desde una copia. Si no existe, restaura el último respaldo |
| Se borró un usuario por error | Restaura el último respaldo. Los ingresos que ya se cobraron se conservan con su nombre |
| Contraseña de respaldo olvidada | No se recupera. Genera un respaldo nuevo con una contraseña que puedas guardar |
| Windows bloquea el programa | **Más información**, **Ejecutar de todas formas** |
| Un movimiento se registró por error | Edítalo o cancélalo desde Ingresos o Egresos. La cancelación queda en la bitácora |

## 7. Seguridad

- La base de datos está cifrada con AES; el respaldo, con AES-GCM y una clave derivada de la contraseña.
- La aplicación no usa internet ni envía datos fuera del equipo.
- Todo cambio queda en la bitácora, que es solo de consulta.
- No hay usuarios ni roles dentro de la app: quien abra la sesión de Windows ve los datos. Los roles y permisos están en el [roadmap](https://github.com/TECMI-ESAU/SV-Cobranza/issues/33).
