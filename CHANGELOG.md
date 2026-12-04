# Historial de cambios

Todos los cambios importantes de SV-Cobranza se registran aquí. Las versiones están en [Releases](https://github.com/TECMI-ESAU/SV-Cobranza/releases).

## [2.1.0] - 2026-12-04

Versión de la Fase 4 (Resultados). No cambia el programa: agrega documentación, gestión del proyecto y el ejecutable en el release.

### Agregado
- README completo: resumen ejecutivo, requerimientos, instalación, configuración, uso, contribución y roadmap.
- Carpeta `docs/` con las guías de instalación, administrador y usuario final, y el manual de usuario en PDF.
- `CONTRIBUTING.md`, `LICENSE` (MIT) y este `CHANGELOG.md`.
- Wiki del proyecto, con la página de gestión del proyecto y CI.
- Integración del repositorio con Zube (tablero Kanban).
- Pipeline de Harness para correr las pruebas como CI alterno (198 de 198 en verde). GitHub Actions sigue como CI principal.
- El `.zip` del ejecutable para Windows se adjunta al release.

### Cambiado
- La versión del ejecutable en `empaquetar.ps1` pasa de 2.0.0 a 2.1.0.

## [2.0.1] - 2026-11-28

Correcciones sobre la v2.0.0, sin cambios en el programa.

### Corregido
- `empaquetar.ps1` busca el JDK solo (PATH, `JAVA_HOME` y carpetas habituales de instalación), para que ya no falle con «jpackage no se reconoce» cuando el JDK está instalado pero no está en el PATH. Exige JDK 17 o superior y avisa si falta el JDK o Maven (PR #73).
- README: la sección de estado indica que la versión 2.0 ya está validada y publicada en `master` (PR #71).

## [2.0.0] - 2026-11-28

Versión con los cambios de la segunda reunión con el cliente. Detalle en [docs/diseno-v2.md](docs/diseno-v2.md).

### Agregado
- Interfaz JavaFX con la paleta del logo y ocho pestañas: Nuevo Usuario, Usuarios, Ingresos, Egresos, Cobros pendientes, Balance, Respaldo y Bitácora.
- Cobros automáticos a 30 días a partir del registro de cada usuario; pagar, condonar y revertir.
- Recordatorios de cobros por vencer y vencidos, con aviso diario.
- Calendario global de experiencia, con 12 fechas cada 28 días.
- Balance por rango de fechas con exportación a Excel.
- 198 pruebas JUnit en el CI.

### Cambiado
- La interfaz pasa de Swing a JavaFX.
- El respaldo cifrado pasa al formato versión 2, **no compatible** con el de la versión 1.

## [1.0.1] - 2026-11-25

### Cambiado
- El diagrama de arquitectura se reemplaza por el diagrama de bloques de la Fase 2.

## [1.0.0] - 2026-11-25

Versión final de la primera etapa.

### Agregado
- Los 29 requerimientos, con interfaz Swing, respaldo cifrado y exportación a Excel.
- Empaquetado a `.exe` con `jpackage`.
- Diagrama de arquitectura.
- Integración continua con 93 pruebas JUnit.

## [0.9.0-beta] - 2026-11-25

### Agregado
- Ingresos, egresos, pendientes, balance, respaldo cifrado, exportación a Excel y bitácora.
- Interfaz Swing y empaquetado a `.exe`.
