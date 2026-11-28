# SV-Cobranza

Sistema de cobranza y control financiero de escritorio, desarrollado en Java para una asociación civil. Sustituye la bitácora en papel y el Excel por un registro único de usuarios atendidos, cobros, ingresos, egresos, balance y respaldo.

> Proyecto integrador del certificado Desarrollo de Software con Java (Tecmilenio). Los datos del repositorio son ficticios.

## Estado

Versión **2.0** en desarrollo (rama `develop`). La versión 1.0.1 sigue en `master` hasta que el responsable del proyecto valide la 2.0. El README completo se entrega en la Fase 4.

### Cambios de la versión 2.0

Vienen de la **segunda reunión con el cliente**, donde se mostró el prototipo (v1.0.1) y se pidió cambiar el flujo: el sistema parte del **registro de cada usuario atendido** y genera solo los cobros. El detalle completo, con las reglas de negocio acordadas, está en [docs/diseno-v2.md](docs/diseno-v2.md).

- Interfaz en **JavaFX** (antes Swing), en español de México, con la paleta del logo de la asociación.
- Ocho pestañas: Nuevo Usuario, Usuarios, Ingresos, Egresos, Cobros pendientes, Balance, Respaldo y Bitácora.
- **Cobros automáticos:** se crean solos a partir del esquema de cada usuario (estancia semanal o mensual, Médico, Psicólogo y Experiencia) para los próximos 30 días. Los becados solo llevan monto de tiendita, que nunca genera cobro.
- **Recordatorios:** una ventana al abrir la app, una vez al día, con un color por tipo de cobro. Se puede reabrir desde la pestaña Cobros pendientes.
- **Cobros pendientes:** un panel plegable por usuario. Desde ahí se paga (con fecha, forma de pago y monto), se condona (con motivo opcional) y se revierte una condonación.
- **Balance:** ingresos menos egresos dentro de un rango Desde-Hasta, con exportación a Excel.
- **Respaldo** cifrado con contraseña en formato versión 2 (no es compatible con la versión 1).
- Los cambios se hicieron por bloques, cada uno en su rama, issue y pull request, dentro del milestone **v2.0**.

## Arquitectura

Diagrama de bloques de la solución: aplicación de escritorio modular en cuatro capas (presentación, módulos de negocio, servicios transversales y datos locales), sin servidor de aplicación ni servidor web. Fuente editable: [docs/arquitectura.drawio](docs/arquitectura.drawio).

![Arquitectura de SV-Cobranza](docs/arquitectura.png)

## Tecnologías

Java 17, Maven, JavaFX 21, H2 embebida (cifrada con AES), Apache POI, JUnit 5 y GitHub Actions.

## Compilar y empaquetar

```powershell
mvn test                                  # compila y corre las pruebas
powershell -ExecutionPolicy Bypass -File .\empaquetar.ps1
```

El segundo comando genera `dist\SV-Cobranza\SV-Cobranza.exe` con Java y JavaFX incluidos (requiere JDK 17+ con `jpackage`). Los datos se guardan en `~\SV-Cobranza-datos`.

### Logo (opcional)

El logo de la asociación no se publica en el repositorio. Si existe el archivo `src/main/resources/logo.jpg`, la aplicación lo muestra; si no, funciona igual sin él. Para incluirlo en tu copia local, cópialo ahí antes de empaquetar (git lo ignora).
