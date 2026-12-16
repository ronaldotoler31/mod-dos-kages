#!/usr/bin/env bash
set -euo pipefail

NEOFORGE_VERSION="21.1.268"
INSTALLER_JAR="neoforge-${NEOFORGE_VERSION}-installer.jar"
INSTALLER_URL="https://maven.neoforged.net/releases/net/neoforged/neoforge/${NEOFORGE_VERSION}/${INSTALLER_JAR}"
BOOTSTRAP_JAR="packwiz-installer-bootstrap.jar"
BOOTSTRAP_URL="https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest/download/packwiz-installer-bootstrap.jar"
PACK_URL="${PACK_URL:-https://raw.githubusercontent.com/ronaldotoler31/mod-dos-kages/main/pack.toml}"

if [ ! -f "libraries/net/neoforged/neoforge/${NEOFORGE_VERSION}/unix_args.txt" ]; then
  echo "[1/3] Baixando NeoForge ${NEOFORGE_VERSION}..."
  curl -fL -o "${INSTALLER_JAR}" "${INSTALLER_URL}"
  echo "[2/3] Instalando servidor NeoForge ${NEOFORGE_VERSION}..."
  java -jar "${INSTALLER_JAR}" --installServer
  rm -f "${INSTALLER_JAR}"
else
  echo "[1-2/3] NeoForge ${NEOFORGE_VERSION} ja instalado."
fi

if [ ! -f "${BOOTSTRAP_JAR}" ]; then
  echo "[3/3] Baixando packwiz-installer-bootstrap.jar..."
  curl -fL -o "${BOOTSTRAP_JAR}" "${BOOTSTRAP_URL}"
fi

echo "[3/3] Sincronizando mods e configs de servidor via Packwiz (${PACK_URL})..."
java -jar "${BOOTSTRAP_JAR}" -g -s server "${PACK_URL}"

chmod +x start_server.sh 2>/dev/null || true
echo "Servidor pronto! Inicie com ./start_server.sh ou pelo Crafty Controller."