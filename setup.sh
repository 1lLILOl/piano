#!/bin/sh

set -e

mkdir -p bin/deps

ARCH=$(uname -m)

case "$ARCH" in
    x86_64)
        NODE_ARCH="x64"
        ;;
    aarch64)
        NODE_ARCH="arm64"
        ;;
    armv7l)
        NODE_ARCH="armv7l"
        ;;
    *)
        echo "Arquitetura não suportada: $ARCH"
        exit 1
        ;;
esac

VERSION="v22.22.3"

FILE="node-$VERSION-linux-$NODE_ARCH.tar.xz"

cd bin/deps

if [ ! -d "node" ]; then

    echo "Baixando Node..."

    wget "https://nodejs.org/dist/$VERSION/$FILE"

    tar -xf "$FILE"

    mv "node-$VERSION-linux-$NODE_ARCH" node

    rm "$FILE"
fi

echo "Instalando npm deps..."

./node/bin/npm install

echo "Criando venv..."

python3 -m venv .venv

echo "Instalando Python deps..."

./.venv/bin/pip install -r requirements.txt