#!/bin/sh
# Finaliza uma feature fazendo merge em develop.

branch=$(git symbolic-ref --short HEAD 2>/dev/null || git name-rev --name-only HEAD)

if ! echo "$branch" | grep -q "^feature/"; then
    echo "Você não está em uma branch feature/*."
    exit 1
fi

git checkout develop && \
git merge --no-ff "$branch" -m "feat: merge $branch into develop" && \
echo "Feature $branch finalizada em develop."
echo "Delete a branch manualmente se desejar: git branch -d $branch"
