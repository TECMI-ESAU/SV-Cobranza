<#
  Genera la aplicacion para Windows en dist\SV-Cobranza\ (SV-Cobranza.exe con Java y JavaFX incluidos).
  Requisitos: JDK 17 o superior (con jpackage) y Maven en el PATH.
  El script busca solo el JDK: primero en el PATH, luego en JAVA_HOME y al final en las carpetas
  habituales de instalacion (Program Files\Java, Eclipse Adoptium, Microsoft, Amazon Corretto, etc.).
  Logo (opcional): copia el archivo a src\main\resources\logo.jpg antes de empaquetar; queda
  incluido solo en tu copia, porque git lo ignora.
  Uso:  powershell -ExecutionPolicy Bypass -File .\empaquetar.ps1
#>
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$VersionMinima = 17

# Devuelve la version mayor de un jpackage.exe, o 0 si no se puede ejecutar.
function Obtener-VersionMayor([string]$jpackage) {
    try {
        $texto = (& $jpackage --version 2>&1 | Select-Object -First 1).ToString()
        return [int](($texto -split '[.\-+]')[0])
    } catch {
        return 0
    }
}

# Busca un jpackage.exe de JDK 17 o superior y devuelve la carpeta del JDK (la que contiene bin).
function Buscar-Jdk {
    $prioritarios = @()
    $enPath = Get-Command jpackage -ErrorAction SilentlyContinue
    if ($enPath) { $prioritarios += $enPath.Source }
    if ($env:JAVA_HOME) { $prioritarios += (Join-Path $env:JAVA_HOME "bin\jpackage.exe") }

    $raices = @(
        "$env:ProgramFiles\Java", "$env:ProgramFiles\Eclipse Adoptium", "$env:ProgramFiles\Microsoft",
        "$env:ProgramFiles\Amazon Corretto", "$env:ProgramFiles\Zulu", "$env:ProgramFiles\BellSoft",
        "$env:ProgramFiles\Semeru", "$env:USERPROFILE\.jdks"
    )
    $otros = @()
    foreach ($raiz in $raices) {
        if (Test-Path $raiz) {
            $otros += Get-ChildItem $raiz -Directory -ErrorAction SilentlyContinue |
                Sort-Object Name -Descending |
                ForEach-Object { Join-Path $_.FullName "bin\jpackage.exe" }
        }
    }

    foreach ($candidato in (@($prioritarios) + @($otros) | Where-Object { $_ } | Select-Object -Unique)) {
        if ((Test-Path $candidato) -and ((Obtener-VersionMayor $candidato) -ge $VersionMinima)) {
            return (Split-Path (Split-Path $candidato -Parent) -Parent)
        }
    }
    return $null
}

$jdk = Buscar-Jdk
if (-not $jdk) {
    throw "No se encontro un JDK $VersionMinima o superior con jpackage. Instala un JDK (por ejemplo Eclipse Temurin 17 o 21), o define JAVA_HOME con su carpeta, y vuelve a ejecutar el script."
}
# Maven y jpackage usan el mismo JDK en esta ventana.
$env:JAVA_HOME = $jdk
$env:Path = "$jdk\bin;$env:Path"
Write-Host "Usando el JDK: $jdk"

if (-not (Get-Command mvn -ErrorAction SilentlyContinue)) {
    throw "No se encontro Maven (mvn). Instala Apache Maven y agrega su carpeta bin al PATH."
}

mvn -B -q package
if ($LASTEXITCODE -ne 0) { throw "Fallo la compilacion o las pruebas." }

if (Test-Path dist) { Remove-Item dist -Recurse -Force }
New-Item -ItemType Directory dist | Out-Null

jpackage --type app-image `
    --name "SV-Cobranza" `
    --input target `
    --main-jar sv-cobranza.jar `
    --main-class mx.tecmilenio.svcobranza.Lanzador `
    --dest dist `
    --app-version 2.1.0 `
    --vendor "Soplando Vida A.C."
if ($LASTEXITCODE -ne 0) { throw "Fallo jpackage." }

Write-Host "Listo: dist\SV-Cobranza\SV-Cobranza.exe (copia la carpeta completa al equipo destino)."
