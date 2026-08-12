#!/bin/sh
# Inicia uma release a partir de develop.

if [ -z "$1" ]; then
    echo "Uso: git flow release start <versao> (ex: 1.0.0)"
    exit 1
fi

git checkout develop && \
git pull origin develop 2>/dev/null || true && \
git checkout -b "release/$1"
