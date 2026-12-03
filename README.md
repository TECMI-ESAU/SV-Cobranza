# SV-Cobranza

Sistema de cobranza y control financiero de escritorio, desarrollado en Java para una asociación civil. Sustituye la bitácora en papel y el Excel por un registro único de usuarios atendidos, cobros, ingresos, egresos, balance y respaldo.

> Proyecto integrador del certificado Desarrollo de Software con Java (Tecmilenio). Los datos del repositorio son ficticios.

## Tabla de contenidos

1. [Resumen ejecutivo](#resumen-ejecutivo)
2. [Estado del proyecto](#estado-del-proyecto)
3. [Requerimientos](#requerimientos)
4. [Instalación](#instalación)
5. [Configuración](#configuración)
6. [Uso](#uso)
7. [Contribución](#contribución)
8. [Roadmap](#roadmap)
9. [Más documentación](#más-documentación)

## Resumen ejecutivo

### Descripción

SV-Cobranza es una aplicación de escritorio para Windows que usa **Soplando Vida A.C.** para llevar la cobranza de las personas que atiende. En un solo lugar se registran los usuarios, se generan sus cobros, se anotan los ingresos y los egresos, y se consulta el balance.

### Problema identificado

**Soplando Vida A.C.** atiende a personas con dependencia a las adicciones y sus ingresos vienen de los usuarios internados. Su área de finanzas la lleva **una sola persona**, sin personal de TI, y maneja unas 120 transacciones al mes.

Antes del sistema, el flujo era: un cobro llega (depósito, transferencia o efectivo) y lo recibe una de **tres personas distintas**; cada una avisa en un **grupo de WhatsApp**; el dato pasa a una **bitácora en papel** y de ahí a un **Excel**. Los cortes semanales **nunca cuadraban**. Los problemas que identificó la persona de finanzas:

- **Duplicidad de registros:** el mismo movimiento podía capturarse más de una vez.
- **Errores de cálculo y de pagos:** el corte semanal no cuadraba.
- **Falta de recordatorio de cobros:** hubo cobros que no se realizaron.
- **Pérdida de registros:** los datos estaban repartidos entre WhatsApp, papel y Excel.
- **Sin balance:** no se sabía cuánto ingresó, cuánto egresó y cuánto quedaba.
- **Sin reportes:** no se podía ver quién ya pagó y quién no.

Intentaron resolverlo con Excel, pero no funcionó porque la persona de finanzas no usa fórmulas.

### Solución

Una aplicación local que parte del **registro de cada usuario atendido** y calcula sola sus cobros:

- **Cobros automáticos** para los próximos 30 días, a partir del esquema de cada usuario: estancia semanal o mensual, Médico, Psicólogo y Experiencia. Los usuarios becados solo llevan monto de tiendita, que nunca genera cobro.
- **Recordatorios** al abrir la app, una vez al día, con un color por tipo de cobro.
- **Pagos y condonaciones** desde la pestaña Cobros pendientes. Un pago crea el ingreso; una condonación no lo crea y se puede revertir.
- **Balance** de ingresos menos egresos en un rango de fechas, con exportación a Excel.
- **Respaldo cifrado** con contraseña, para llevar los datos a otro equipo.
- **Bitácora** de todas las operaciones.

Las reglas de negocio acordadas con el cliente están en [docs/diseno-v2.md](docs/diseno-v2.md).

### Arquitectura

Aplicación de escritorio modular en cuatro capas (presentación, módulos de negocio, servicios transversales y datos locales), sin servidor de aplicación ni servidor web. Fuente editable: [docs/arquitectura.drawio](docs/arquitectura.drawio).

![Arquitectura de SV-Cobranza](docs/arquitectura.png)

El código está en `src/main/java/mx/tecmilenio/svcobranza/`:

| Paquete | Contenido |
|---|---|
| `ui` | Interfaz JavaFX: ventana principal, ocho pestañas, diálogos y avisos |
| `service` | Reglas de negocio: usuarios, cobros, recordatorios, movimientos, balance, experiencia, respaldo cifrado, bitácora y exportación a Excel |
| `model` | Clases de datos y enumeraciones (usuario, cobro, movimiento, categorías, estados) |
| `db` | Base de datos H2 y los objetos de acceso a datos (DAO) |

## Estado del proyecto

Versión **2.0.1**, validada por el responsable del proyecto y publicada en `master`. Las versiones publicadas están en [Releases](https://github.com/TECMI-ESAU/SV-Cobranza/releases) y su historial en [CHANGELOG.md](CHANGELOG.md).

### Cambios de la versión 2.0

Vienen de la **segunda reunión con el cliente**, donde se mostró el prototipo (v1.0.1) y se pidió cambiar el flujo: el sistema parte del **registro de cada usuario atendido** y genera solo los cobros.

- Interfaz en **JavaFX** (antes Swing), en español de México, con la paleta del logo de la asociación.
- Ocho pestañas: Nuevo Usuario, Usuarios, Ingresos, Egresos, Cobros pendientes, Balance, Respaldo y Bitácora.
- Cobros automáticos, recordatorios, cobros pendientes con pagar, condonar y revertir, balance con exportación a Excel y respaldo cifrado en formato versión 2 (no es compatible con la versión 1).
- Los cambios se hicieron por bloques, cada uno en su rama, issue y pull request, dentro del milestone **v2.0**.

## Requerimientos

La solución es una aplicación local: **no necesita servidor de aplicación, servidor web ni servidor de base de datos**. La base de datos H2 va embebida en la aplicación y no se instala aparte.

### Para usar la aplicación (usuario final)

| Requerimiento | Detalle |
|---|---|
| Sistema operativo | Windows de 64 bits |
| Espacio en disco | Unos 200 MB |
| Pantalla | Al menos 900 x 600 puntos |
| Java | **No se instala**: el ejecutable incluye Java y JavaFX |
| Internet | No se necesita |
| Excel | Solo para abrir los reportes `.xlsx` exportados |

### Para desarrollar, probar y empaquetar

| Requerimiento | Detalle |
|---|---|
| JDK | **17 o superior** (el proyecto compila con `maven.compiler.release` 17). Para empaquetar, el JDK debe incluir `jpackage` |
| Apache Maven | Necesario para compilar y correr las pruebas. Debe estar en el `PATH` |
| Git | Para clonar el repositorio |
| Sistema operativo | Windows para generar el `.exe`. Las pruebas corren también en Linux (así lo hace el CI) |

### Paquetes adicionales

Maven los descarga solos desde `pom.xml`:

| Paquete | Versión | Para qué |
|---|---|---|
| JavaFX (`javafx-controls`) | 21.0.12 | Interfaz gráfica |
| H2 Database | 2.3.232 | Base de datos embebida, cifrada con AES |
| Apache POI (`poi-ooxml`) | 5.3.0 | Exportación a Excel |
| JUnit Jupiter | 5.10.2 | Pruebas (solo al probar) |

## Instalación

### Ambiente de desarrollo

```powershell
git clone https://github.com/TECMI-ESAU/SV-Cobranza.git
cd SV-Cobranza
git checkout develop      # rama de integración
mvn -B package            # compila, corre las pruebas y genera target\sv-cobranza.jar
```

Verifica antes que `java -version` muestre 17 o superior y que `mvn -version` funcione. El JAR resultante incluye todas las dependencias y se puede abrir con:

```powershell
java -jar target\sv-cobranza.jar
```

El JAR incluye las librerías de JavaFX del sistema operativo donde se compiló. Para otro sistema, compílalo allí.

### Ejecutar las pruebas manualmente

```powershell
mvn test                                  # todas las pruebas JUnit
mvn test -Dtest=CobroServiceTest          # solo una clase de pruebas
mvn test -Dtest=CobroServiceTest#nombre   # un solo método
```

Los reportes quedan en `target\surefire-reports`. Las mismas pruebas corren en GitHub Actions con cada push y cada pull request a `develop` y `master` (flujo en `.github/workflows/ci.yml`).

Para probar la aplicación a mano, sigue el [guion de prueba](docs/guia-administrador.md#validar-la-instalación) o el [manual de usuario](docs/manual-de-usuario.pdf).

### Implementación en producción (ambiente local)

El producto se entrega como una **carpeta con el ejecutable**, sin instalador. La solución se implementa en el equipo de la asociación; no se despliega en la nube (ver [issue #34](https://github.com/TECMI-ESAU/SV-Cobranza/issues/34)).

**Opción A: usar el ejecutable ya generado.** Descarga `SV-Cobranza-v2.1.0.zip` desde el release [v2.1.0](https://github.com/TECMI-ESAU/SV-Cobranza/releases/tag/v2.1.0) (los releases anteriores no incluyen el ejecutable), descomprímelo en un disco local (por ejemplo `C:\SV-Cobranza`) y abre `SV-Cobranza.exe`.

**Opción B: generarlo desde el código.**

```powershell
powershell -ExecutionPolicy Bypass -File .\empaquetar.ps1
```

El script busca solo el JDK (en el `PATH`, en `JAVA_HOME` y en las carpetas habituales), corre `mvn package` y llama a `jpackage`. Deja el resultado en `dist\SV-Cobranza\SV-Cobranza.exe`. Copia la **carpeta completa**, no solo el `.exe`, al equipo destino.

La primera vez, Windows puede mostrar «Windows protegió tu PC» porque el programa no tiene firma digital comercial. Pulsa **Más información** y luego **Ejecutar de todas formas**.

Más detalle en [docs/instalacion.md](docs/instalacion.md).

## Configuración

SV-Cobranza **no usa archivos de configuración editables**. Todo se ajusta desde la propia aplicación o con los valores fijos del proyecto.

### Configuración del producto

| Qué | Dónde y cómo |
|---|---|
| Carpeta de datos | `C:\Users\<usuario>\SV-Cobranza-datos`. Se crea sola al abrir la app. Es independiente de la carpeta del programa |
| Base de datos | Archivo `.mv.db` de H2, **cifrado con AES** |
| Clave de cifrado | Archivo `clave.key` en la carpeta de datos. Se genera al azar la primera vez. **Sin ella la base no se puede abrir**: guarda un respaldo |
| Días de aviso | Pestaña **Usuarios**, sección Recordatorios/Experiencia. Valores de 0 a 30; por defecto 7 días para experiencia y 3 para cobros mensuales |
| Calendario de experiencia | Pestaña **Usuarios**. Se captura una vez la primera fecha; después se generan 12 fechas cada 28 días |
| Respaldo | Pestaña **Respaldo**. Archivo `.svr` cifrado con contraseña de al menos 4 caracteres |
| Logo (opcional) | Copia el archivo a `src/main/resources/logo.jpg` antes de empaquetar. Git lo ignora y la app funciona igual sin él |

Cada usuario de Windows tiene su propia carpeta de datos. Para llevar la información a otro equipo se usa el respaldo.

### Configuración de los requerimientos

| Qué | Dónde |
|---|---|
| Versión de Java | `maven.compiler.release` en `pom.xml` (17) y `$VersionMinima` en `empaquetar.ps1` |
| Dependencias y versiones | `pom.xml` |
| Empaquetado | `empaquetar.ps1` (nombre, versión, empresa y clase principal `mx.tecmilenio.svcobranza.Lanzador`) |
| Integración continua | `.github/workflows/ci.yml` (Java 17, `mvn -B test`) |

## Uso

### Usuario final

El personal administrativo de la asociación usa las ocho pestañas de la aplicación. La referencia completa es el **manual de usuario**, con capturas y solución de problemas:

- [Manual de usuario v2.0.1 (PDF)](docs/manual-de-usuario.pdf)
- [Guía de usuario final](docs/guia-usuario.md): resumen de las tareas habituales

Primer uso en seis pasos: abrir el programa, registrar usuarios, capturar la primera fecha de experiencia, revisar los cobros, registrar los pagos y generar un respaldo.

### Administrador

Quien instala y mantiene el equipo se apoya en la [guía de administrador](docs/guia-administrador.md): instalación, ubicación y cifrado de los datos, respaldo y restauración, traslado a otro equipo, actualización del programa y recuperación ante fallas.

## Contribución

Resumen del flujo, que es el que usa el proyecto. La guía completa está en [CONTRIBUTING.md](CONTRIBUTING.md).

1. **Clona** el repositorio (o haz un fork, si no tienes permisos de escritura):
   ```powershell
   git clone https://github.com/TECMI-ESAU/SV-Cobranza.git
   cd SV-Cobranza
   ```
2. **Crea una rama** desde `develop`, con un nombre que indique el tipo de cambio:
   ```powershell
   git checkout develop
   git pull origin develop
   git checkout -b feature/nombre-del-cambio
   ```
3. **Trabaja y prueba**: haz commits pequeños y corre `mvn test` antes de subir.
4. **Sube la rama** y abre el **pull request** hacia `develop`, enlazando el issue (por ejemplo `Closes #75`):
   ```powershell
   git push -u origin feature/nombre-del-cambio
   ```
5. **Espera la revisión y el merge.** El pull request debe tener el CI en verde. Cuando el responsable lo apruebe, se integra a `develop`. `master` solo recibe versiones listas, mediante otro pull request desde `develop`.

Los issues se organizan en milestones y llevan etiquetas de tipo, prioridad, módulo y estimación. Más sobre el seguimiento y la integración continua en la [wiki](https://github.com/TECMI-ESAU/SV-Cobranza/wiki).

## Roadmap

Requerimientos que se implementarán en un futuro. Quedaron fuera del alcance de las versiones actuales y están registrados como issues con la etiqueta `fuera-de-alcance`:

| Issue | Requerimiento futuro |
|---|---|
| [#30](https://github.com/TECMI-ESAU/SV-Cobranza/issues/30) | Presupuesto por programa y comparación contra lo real |
| [#31](https://github.com/TECMI-ESAU/SV-Cobranza/issues/31) | Importar los datos del Excel actual |
| [#32](https://github.com/TECMI-ESAU/SV-Cobranza/issues/32) | Facturas, recibos, donativos deducibles y documentos para el SAT |
| [#33](https://github.com/TECMI-ESAU/SV-Cobranza/issues/33) | Varios usuarios, roles y permisos |
| [#34](https://github.com/TECMI-ESAU/SV-Cobranza/issues/34) | Acceso desde celular o desde la nube |
| [#35](https://github.com/TECMI-ESAU/SV-Cobranza/issues/35) | Integración con bancos o con otros sistemas |

## Más documentación

- [Wiki del proyecto](https://github.com/TECMI-ESAU/SV-Cobranza/wiki)
- [Diseño de la versión 2.0 y reglas de negocio](docs/diseno-v2.md)
- [Historial de cambios](CHANGELOG.md)
