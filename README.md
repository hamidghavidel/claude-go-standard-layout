# go-init

A Claude Code skill for scaffolding production-ready Go projects from scratch.

## What It Does

`go-init` interactively creates a new Go project with:

- Standard Go project layout (`cmd/`, `internal/`, `pkg/`)
- Echo HTTP framework
- Cobra CLI with migration commands
- MySQL/PostgreSQL/SQLite support
- Goose migrations
- Prometheus metrics per feature
- Multi-stage Dockerfile
- Makefile with build, test, lint, migrate targets
- golangci-lint with 68 enabled linters
- Dependency injection via constructors
- Feature-based package organization

## Installation

### Option 1: Setup Script (Recommended)

```bash
git clone https://github.com/hamidghavidel/claude-go-standard-layout.git
cd claude-go-standard-layout
chmod +x setup.sh
./setup.sh
```

### Option 2: Manual

```bash
git clone https://github.com/hamidghavidel/claude-go-standard-layout.git ~/.claude/skills/go-init
```

### Verify Installation

```bash
claude skills list
# Should show: go-init
```

## Usage

In Claude Code, type:

```
/go-init
```

Claude will ask you 8 questions to customize the scaffold:
1. Project name (default: `myapp`)
2. Go module path (default: `github.com/user/myapp`)
3. Database (mysql, postgres, sqlite)
4. Include CLI tool? (yes/no)
5. Include migrations? (yes/no)
6. Include Docker? (yes/no)
7. Include Prometheus metrics? (yes/no)
8. Initial feature name (default: `user`)

## Generated Project Structure

```
.
├── cmd/
│   ├── server/main.go
│   └── cli/
│       ├── main.go
│       └── migrate/
├── internal/<feature>/
│   ├── handler.go
│   ├── service.go
│   ├── repository.go
│   ├── model.go
│   ├── domain.go
│   ├── errors.go
│   ├── validate.go
│   ├── response.go
│   └── metric.go
├── pkg/
│   ├── db/connect.go
│   └── logger/logger.go
├── configs/
│   ├── config.go
│   ├── app.go
│   ├── http.go
│   └── <db>.go
├── migrations/
├── Dockerfile
├── Makefile
├── .golangci.yml
├── .env.example
└── go.mod
```

## Architecture Patterns

### Dependency Injection
```go
repo := user.NewRepository(dbConn)
svc := user.NewService(repo)
handler := user.NewHandler(svc)
```

### Layered Architecture
- **Handler** — HTTP concerns
- **Service** — Business logic
- **Repository** — Data access

## Makefile Commands

| Command | Description |
|---------|-------------|
| `make build` | Build server binary |
| `make build-cli` | Build CLI binary |
| `make run` | Run server |
| `make test` | Run tests with coverage |
| `make lint` | Run golangci-lint |
| `make migrate-up` | Run pending migrations |
| `make migrate-down` | Rollback last migration |

## Requirements

- Go 1.22+
- Claude Code CLI

## License

MIT