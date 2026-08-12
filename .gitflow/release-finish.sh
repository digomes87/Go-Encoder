#!/bin/sh
# Finaliza uma release: merge em main e develop, tag na main.

branch=$(git symbolic-ref --short HEAD 2>/dev/null || git name-rev --name-only HEAD)

if ! echo "$branch" | grep -q "^release/"; then
    echo "Você não está em uma branch release/*."
    exit 1
fi

version=${branch#release/}

git checkout main && \
git merge --no-ff "$branch" -m "release: $version" && \
git tag -a "v$version" -m "Release v$version" && \
git checkout develop && \
git merge --no-ff main -m "chore: merge release $version into develop" && \
echo "Release v$version finalizada."
echo "Delete a branch manualmente se desejar: git branch -d $branch"
