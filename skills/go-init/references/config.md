# Configuration Templates

## Config Loader (`configs/config.go`)

```go
package configs

import (
	"fmt"
	"log/slog"

	"github.com/caarlos0/env/v11"
	"github.com/joho/godotenv"
)

type Config struct {
	App   App   `envPrefix:"APP_"`
	Http  Http  `envPrefix:"HTTP_"`
	MySQL MySQL `envPrefix:"MYSQL_"`
}

func Configure() (*Config, error) {
	err := godotenv.Load(".env")
	if err != nil {
		slog.With("err", err.Error()).Error("reading .env file error")
	}

	cfg := &Config{}
	if err := env.Parse(cfg); err != nil {
		return nil, fmt.Errorf("parsing configuration error: %w", err)
	}

	return cfg, nil
}
```

## App Config (`configs/app.go`)

```go
package configs

type App struct {
	Name string `env:"NAME" envDefault:"go-boilerplate"`
	Env  string `env:"ENV" envDefault:"development"`
}
```

## HTTP Config (`configs/http.go`)

```go
package configs

type Http struct {
	Port    string `env:"PORT" envDefault:"8080"`
	Address string `env:"ADDRESS" envDefault:"0.0.0.0"`
}
```

## MySQL Config (`configs/mysql.go`)

```go
package configs

type MySQL struct {
	Host     string `env:"HOST" envDefault:"localhost"`
	Port     string `env:"PORT" envDefault:"3306"`
	User     string `env:"USER" envDefault:"root"`
	Password string `env:"PASSWORD" envDefault:""`
	Database string `env:"DATABASE" envDefault:"go_app"`
}
```

## PostgreSQL Config (`configs/postgres.go`)

```go
package configs

type Postgres struct {
	Host     string `env:"HOST" envDefault:"localhost"`
	Port     string `env:"PORT" envDefault:"5432"`
	User     string `env:"USER" envDefault:"postgres"`
	Password string `env:"PASSWORD" envDefault:""`
	Database string `env:"DATABASE" envDefault:"go_app"`
	SSLMode  string `env:"SSL_MODE" envDefault:"disable"`
}
```

## SQLite Config (`configs/sqlite.go`)

```go
package configs

type SQLite struct {
	File string `env:"FILE" envDefault:"app.db"`
}
```
