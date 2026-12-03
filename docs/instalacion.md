# Instalación de SV-Cobranza

Esta guía explica cómo dejar SV-Cobranza funcionando. Hay dos caminos: usar el ejecutable ya generado (lo habitual) o generarlo desde el código.

## 1. Instalar el ejecutable en la computadora de la asociación

### Requisitos

- Windows de 64 bits.
- Unos 200 MB libres en un disco local.
- No se instala Java: el ejecutable lo incluye. Tampoco necesita internet.

### Pasos

1. Descarga `SV-Cobranza-v2.1.0.zip` desde el release [v2.1.0](https://github.com/TECMI-ESAU/SV-Cobranza/releases/tag/v2.1.0).
2. Descomprímelo en un **disco local**, por ejemplo `C:\SV-Cobranza`. No lo ejecutes desde una unidad de red ni desde un `.zip` sin descomprimir.
3. Abre la carpeta y haz doble clic en `SV-Cobranza.exe`. Copia siempre la carpeta completa, no solo el `.exe`.
4. Si lo deseas, crea un acceso directo: clic derecho en `SV-Cobranza.exe`, **Enviar a**, **Escritorio (crear acceso directo)**.

### Aviso de Windows

La primera vez puede aparecer «Windows protegió tu PC», porque el programa no tiene firma digital comercial. Pulsa **Más información** y luego **Ejecutar de todas formas**. Solo sale una vez por equipo.

### Dónde quedan los datos

La app crea `C:\Users\<usuario>\SV-Cobranza-datos` al abrirse. Esa carpeta es independiente de la del programa: actualizar o mover el programa no borra los datos. Detalles en la [guía de administrador](guia-administrador.md).

## 2. Generar el ejecutable desde el código

### Requisitos

| Herramienta | Versión |
|---|---|
| JDK con `jpackage` | 17 o superior |
| Apache Maven | En el `PATH` |
| Git | Para clonar |
| Windows | Para generar el `.exe` |

### Pasos

```powershell
git clone https://github.com/TECMI-ESAU/SV-Cobranza.git
cd SV-Cobranza
powershell -ExecutionPolicy Bypass -File .\empaquetar.ps1
```

El script busca solo el JDK (primero en el `PATH`, luego en `JAVA_HOME` y al final en las carpetas habituales de instalación), compila, corre las pruebas y llama a `jpackage`. El resultado queda en `dist\SV-Cobranza\SV-Cobranza.exe`.

Si falla con «No se encontro un JDK», instala un JDK 17 o superior (por ejemplo Eclipse Temurin) o define `JAVA_HOME` con su carpeta. Si falla con «No se encontro Maven», agrega la carpeta `bin` de Maven al `PATH`.

### Logo (opcional)

El logo de la asociación no se publica. Si quieres incluirlo, copia el archivo a `src\main\resources\logo.jpg` antes de empaquetar. Git lo ignora, y la aplicación funciona igual sin él.

## 3. Ambiente de desarrollo

```powershell
git clone https://github.com/TECMI-ESAU/SV-Cobranza.git
cd SV-Cobranza
git checkout develop
mvn -B package
```

`mvn -B package` compila, ejecuta las pruebas JUnit y genera `target\sv-cobranza.jar`. Para solo correr las pruebas:

```powershell
mvn test
mvn test -Dtest=CobroServiceTest
```

Los reportes de pruebas quedan en `target\surefire-reports`. Las mismas pruebas corren en GitHub Actions con cada push y pull request a `develop` y `master`.

## 4. Actualizar a una versión nueva

1. Haz un respaldo desde la pestaña **Respaldo** y guárdalo fuera del equipo.
2. Cierra la aplicación.
3. Descarga el `.zip` de la versión nueva y descomprímelo en otra carpeta.
4. Abre el `.exe` nuevo. Los datos se conservan, porque están en `SV-Cobranza-datos`.
5. Cuando compruebes que todo está bien, borra la carpeta de la versión anterior.

Los respaldos de la versión 1 no se pueden restaurar en la versión 2.
