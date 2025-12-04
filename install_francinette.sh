#!/bin/bash
set -e

# Instalar dependencias necesarias
apt-get update
apt-get install -y python3-venv

# Crear carpeta fija para Francinette
mkdir -p /opt/francinette
cd /opt/francinette

# Descargar e instalar Francinette
bash -c "$(curl -fsSL https://raw.github.com/xicodomingues/francinette/master/bin/install.sh)"

# Añadir al PATH si no está ya
if ! grep -q "/opt/francinette" ~/.bashrc; then
    echo 'export PATH="/opt/francinette:${PATH}"' >> ~/.bashrc
fi

echo "Francinette instalado en /opt/francinette"
