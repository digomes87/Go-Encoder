#!/bin/sh
# Inicia um hotfix a partir de main.

if [ -z "$1" ]; then
    echo "Uso: git flow hotfix start <versao> (ex: 1.0.1)"
    exit 1
fi

git checkout main && \
git pull origin main 2>/dev/null || true && \
git checkout -b "hotfix/$1"
