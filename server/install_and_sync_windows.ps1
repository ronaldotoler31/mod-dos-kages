$ErrorActionPreference = "Stop"

$NeoForgeVersion = "21.1.268"
$InstallerJar = "neoforge-$NeoForgeVersion-installer.jar"
$InstallerUrl = "https://maven.neoforged.net/releases/net/neoforged/neoforge/$NeoForgeVersion/$InstallerJar"
$BootstrapJar = "packwiz-installer-bootstrap.jar"
$BootstrapUrl = "https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest/download/packwiz-installer-bootstrap.jar"
$PackUrl = if ($env:PACK_URL) { $env:PACK_URL } else { "https://raw.githubusercontent.com/ronaldotoler31/mod-dos-kages/main/pack.toml" }

if (-not (Test-Path "libraries\net\neoforged\neoforge\$NeoForgeVersion\win_args.txt")) {
    Write-Host "[1/3] Baixando NeoForge $NeoForgeVersion..."
    Invoke-WebRequest -Uri $InstallerUrl -OutFile $InstallerJar -UseBasicParsing
    Write-Host "[2/3] Instalando servidor NeoForge $NeoForgeVersion..."
    java -jar $InstallerJar --installServer
    if ($LASTEXITCODE -ne 0) { throw "Falha ao instalar NeoForge" }
    Remove-Item $InstallerJar -Force -ErrorAction SilentlyContinue
} else {
    Write-Host "[1-2/3] NeoForge $NeoForgeVersion ja instalado."
}

if (-not (Test-Path $BootstrapJar)) {
    Write-Host "[3/3] Baixando packwiz-installer-bootstrap.jar..."
    Invoke-WebRequest -Uri $BootstrapUrl -OutFile $BootstrapJar -UseBasicParsing
}

Write-Host "[3/3] Sincronizando mods e configs de servidor via Packwiz ($PackUrl)..."
java -jar $BootstrapJar -g -s server $PackUrl
if ($LASTEXITCODE -ne 0) { throw "Falha ao sincronizar Packwiz" }

Write-Host "Servidor pronto! Inicie com .\start_server.bat"
