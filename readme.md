# Encoder for Video

Projeto Go para encode de vídeo.

## Git Flow

Este repositório segue o **Git Flow** com duas branches persistentes:

- `main` — código em produção. **Protegida contra commits/push diretos.**
- `develop` — integração contínua. Base para features e releases.

### Branches temporárias

| Prefixo      | Origem   | Destino        | Quando usar                                    |
|--------------|----------|----------------|------------------------------------------------|
| `feature/*`  | `develop`| `develop`      | Novas funcionalidades e melhorias              |
| `release/*`  | `develop`| `main` + `develop` | Preparar uma nova versão de produção       |
| `hotfix/*`   | `main`   | `main` + `develop` | Correção urgente em produção               |

### Comandos

O repositório possui aliases locais que simulam o `git-flow-avh` sem depender de instalação extra. Após clonar, execute uma vez:

```bash
git config --local include.path ../.gitconfig
```

#### Feature

```bash
# Criar feature a partir de develop
git flow-feature-start nome-da-feature

# Finalizar: merge em develop
git flow-feature-finish
```

#### Release

```bash
# Criar release a partir de develop
git flow-release-start 1.0.0

# Finalizar: merge em main com tag e back-merge em develop
git flow-release-finish
```

#### Hotfix

```bash
# Criar hotfix a partir de main
git flow-hotfix-start 1.0.1

# Finalizar: merge em main com tag e back-merge em develop
git flow-hotfix-finish
```

### Proteção de `main`

Hooks locais estão configurados em `.git/hooks/`:

- `pre-commit` — bloqueia commits diretos em `main`.
- `pre-push` — bloqueia push direto de `main`.
- `post-checkout` — avisa ao trocar para `main`.

> Para reforço adicional, configure proteção de branch no GitHub/GitLab (require PR/review, bloquear push direto).

## Instalação

```bash
go mod tidy
go run .
```
