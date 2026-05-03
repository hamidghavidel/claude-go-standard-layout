# Server Main Template

Template for `cmd/server/main.go`.

## Variables
- `{{MODULE}}` — Go module path (e.g., `github.com/user/myapp`)
- `{{FEATURE}}` — First feature name (e.g., `user`)
- `{{DB_DRIVER}}` — Database driver import (`mysql`, `postgres`, `sqlite`)
- `{{DB_DSN_FUNC}}` — DSN builder function name
- `{{METRICS}}` — Whether to include Prometheus metrics

## Template

```go
package main

import (
	"context"
	"fmt"
	"log/slog"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"github.com/labstack/echo/v4"
	"github.com/labstack/echo/v4/middleware"
{{- if .Metrics }}
	"github.com/prometheus/client_golang/prometheus/promhttp"
{{- end }}

	"{{MODULE}}/configs"
	"{{MODULE}}/internal/{{FEATURE}}"
	"{{MODULE}}/pkg/db"
	"{{MODULE}}/pkg/logger"
)

func main() {
	cnf, err := configs.Configure()
	if err != nil {
		panic(err)
	}

	log := logger.GetLogger(cnf.App.Env, cnf.App.Name)
	slog.SetDefault(log)

	log.Info("starting server")

	dbConn, err := db.Connect({{DB_DSN_FUNC}}(cnf))
	if err != nil {
		log.Error("failed to connect to database", slog.String("error", err.Error()))
		os.Exit(1)
	}
	defer dbConn.Close()

	{{FEATURE}}Repo := {{FEATURE}}.NewRepository(dbConn)
	{{FEATURE}}Svc := {{FEATURE}}.NewService({{FEATURE}}Repo)
	{{FEATURE}}Handler := {{FEATURE}}.NewHandler({{FEATURE}}Svc)

{{- if .Metrics }}
	{{FEATURE}}.RegisterMetrics()
{{- end }}

	e := echo.New()
	e.HideBanner = true

	e.Use(middleware.Logger())
	e.Use(middleware.Recover())

	e.GET("/health", func(c echo.Context) error {
		return c.JSON(http.StatusOK, map[string]string{"status": "ok"})
	})

{{- if .Metrics }}
	e.GET("/metrics", echo.WrapHandler(promhttp.Handler()))
{{- end }}

	{{FEATURE}}s := e.Group("/{{FEATURE}}s")
	{{FEATURE}}s.POST("", {{FEATURE}}Handler.Create)
	{{FEATURE}}s.GET("/:id", {{FEATURE}}Handler.Get)
	{{FEATURE}}s.PUT("/:id", {{FEATURE}}Handler.Update)
	{{FEATURE}}s.DELETE("/:id", {{FEATURE}}Handler.Delete)

	go func() {
		addr := cnf.Http.Address + ":" + cnf.Http.Port
		log.Info("server listening", slog.String("address", addr))
		if err := e.Start(addr); err != nil && err != http.ErrServerClosed {
			log.Error("server error", slog.String("error", err.Error()))
			os.Exit(1)
		}
	}()

	quit := make(chan os.Signal, 1)
	signal.Notify(quit, syscall.SIGINT, syscall.SIGTERM)
	<-quit

	log.Info("shutting down server")

	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()

	if err := e.Shutdown(ctx); err != nil {
		log.Error("server shutdown error", slog.String("error", err.Error()))
	}
}
```

## DSN Builders

### MySQL
```go
func mysqlDSN(cnf *configs.Config) string {
	return fmt.Sprintf("%s:%s@tcp(%s:%s)/%s?parseTime=true",
		cnf.MySQL.User, cnf.MySQL.Password, cnf.MySQL.Host, cnf.MySQL.Port, cnf.MySQL.Database)
}
```

### PostgreSQL
```go
func postgresDSN(cnf *configs.Config) string {
	return fmt.Sprintf("postgres://%s:%s@%s:%s/%s?sslmode=disable",
		cnf.Postgres.User, cnf.Postgres.Password, cnf.Postgres.Host, cnf.Postgres.Port, cnf.Postgres.Database)
}
```

### SQLite
```go
func sqliteDSN(cnf *configs.Config) string {
	return cnf.SQLite.File
}
```
