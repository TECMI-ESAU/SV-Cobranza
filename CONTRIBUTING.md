# Cómo contribuir a SV-Cobranza

Gracias por querer ayudar. Esta guía describe el flujo que usa el proyecto, de clonar el repositorio a que tu cambio se integre.

## Antes de empezar

- Revisa los [issues](https://github.com/TECMI-ESAU/SV-Cobranza/issues) abiertos. Cada cambio parte de un issue: si no existe, crea uno que explique qué quieres cambiar y por qué.
- Los requerimientos que no están en el alcance actual tienen la etiqueta `fuera-de-alcance` y aparecen en el [roadmap del README](README.md#roadmap).
- Necesitas JDK 17 o superior, Maven y Git. Los pasos de instalación están en [docs/instalacion.md](docs/instalacion.md).

## Pasos

### 1. Clona el repositorio

Si tienes permisos de escritura:

```powershell
git clone https://github.com/TECMI-ESAU/SV-Cobranza.git
cd SV-Cobranza
```

Si no los tienes, haz un **fork** desde GitHub (botón *Fork*) y clona tu copia:

```powershell
git clone https://github.com/<tu-usuario>/SV-Cobranza.git
cd SV-Cobranza
git remote add upstream https://github.com/TECMI-ESAU/SV-Cobranza.git
```

### 2. Crea una rama nueva

Parte siempre de `develop`, que es la rama de integración. `master` solo recibe versiones ya probadas.

```powershell
git checkout develop
git pull origin develop        # con fork: git pull upstream develop
git checkout -b feature/nombre-del-cambio
```

El prefijo de la rama indica el tipo de cambio:

| Prefijo | Para qué |
|---|---|
| `feature/` | Funcionalidad nueva |
| `fix/` | Corrección de un error |
| `docs/` | Documentación |

### 3. Haz el cambio y pruébalo

- Haz commits pequeños, con un mensaje en español que diga qué cambió.
- Sigue el estilo del código existente. Los textos de la interfaz y la documentación están en español de México.
- Corre las pruebas antes de subir. Deben pasar todas:

```powershell
mvn test
```

- Si agregas o cambias lógica en `service/`, `db/` o `model/`, agrega o ajusta su prueba JUnit en `src/test/java`.
- No subas datos reales, claves ni el logo de la asociación. Git ya ignora `clave.key`, `*.mv.db`, `dist/` y `logo.jpg`.

### 4. Sube la rama y abre el pull request

```powershell
git push -u origin feature/nombre-del-cambio
```

En GitHub abre un **pull request** hacia `develop` (no hacia `master`). En la descripción:

- Explica qué cambia y cómo lo probaste.
- Enlaza el issue con `Closes #<número>`, para que se cierre solo al integrarse.
- Asigna el milestone y las etiquetas que correspondan.

### 5. Espera la revisión y el merge

1. El CI de GitHub Actions corre `mvn test` en tu pull request. Debe quedar en verde.
2. El responsable del proyecto revisa el cambio. Puede pedirte ajustes: haz los commits en la misma rama y se actualizan solos en el pull request.
3. Cuando lo aprueba, hace el **merge** a `develop`.
4. Las versiones se publican con un pull request de `develop` a `master`, un tag y un release en GitHub.

Después del merge puedes borrar tu rama.

## Etiquetas de los issues

| Grupo | Ejemplos |
|---|---|
| Tipo | `tipo: funcional`, `tipo: base`, `tipo: seguridad`, `tipo: cambio de cliente` |
| Prioridad | `prioridad: imprescindible`, `prioridad: importante`, `prioridad: deseable` |
| Módulo | `modulo: usuarios`, `modulo: ingresos`, `modulo: egresos`, `modulo: pendientes`, `modulo: balance`, `modulo: respaldo`, `modulo: bitacora`, `modulo: base` y otros |
| Estimación | `estimacion: 1h` a `estimacion: 12h` |
| Alcance | `fuera-de-alcance` |

## Cómo reportar un error

Abre un issue con la etiqueta `bug` e incluye: la versión (aparece en el release), qué hacías, qué esperabas, qué pasó y el mensaje exacto que mostró la app. No pegues datos reales de usuarios atendidos.
