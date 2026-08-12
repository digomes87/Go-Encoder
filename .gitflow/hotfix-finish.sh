#!/bin/sh
# Finaliza um hotfix: merge em main e develop, tag na main.

branch=$(git symbolic-ref --short HEAD 2>/dev/null || git name-rev --name-only HEAD)

if ! echo "$branch" | grep -q "^hotfix/"; then
    echo "Você não está em uma branch hotfix/*."
    exit 1
fi

version=${branch#hotfix/}

git checkout main && \
git merge --no-ff "$branch" -m "hotfix: $version" && \
git tag -a "v$version" -m "Hotfix v$version" && \
git checkout develop && \
git merge --no-ff main -m "chore: merge hotfix $version into develop" && \
echo "Hotfix v$version finalizado."
echo "Delete a branch manualmente se desejar: git branch -d $branch"
