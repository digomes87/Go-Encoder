#!/bin/sh
# Inicia uma feature a partir de develop.

if [ -z "$1" ]; then
    echo "Uso: git flow feature start <nome-da-feature>"
    exit 1
fi

git checkout develop && \
git pull origin develop 2>/dev/null || true && \
git checkout -b "feature/$1"
