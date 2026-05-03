# Database Connection Template

Template for `pkg/db/connect.go`.

## MySQL

```go
package db

import (
	"context"
	"database/sql"
	"time"

	_ "github.com/go-sql-driver/mysql"
)

func Connect(dsn string) (*sql.DB, error) {
	conn, err := sql.Open("mysql", dsn)
	if err != nil {
		return nil, err
	}

	ctx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
	defer cancel()

	if err := conn.PingContext(ctx); err != nil {
		return nil, err
	}

	conn.SetConnMaxLifetime(3 * time.Minute)
	conn.SetMaxIdleConns(8)
	conn.SetMaxOpenConns(8)

	return conn, nil
}
```

## PostgreSQL

```go
package db

import (
	"context"
	"database/sql"
	"time"

	_ "github.com/lib/pq"
)

func Connect(dsn string) (*sql.DB, error) {
	conn, err := sql.Open("postgres", dsn)
	if err != nil {
		return nil, err
	}

	ctx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
	defer cancel()

	if err := conn.PingContext(ctx); err != nil {
		return nil, err
	}

	conn.SetConnMaxLifetime(3 * time.Minute)
	conn.SetMaxIdleConns(8)
	conn.SetMaxOpenConns(8)

	return conn, nil
}
```

## SQLite

```go
package db

import (
	"database/sql"

	_ "github.com/mattn/go-sqlite3"
)

func Connect(dsn string) (*sql.DB, error) {
	conn, err := sql.Open("sqlite3", dsn)
	if err != nil {
		return nil, err
	}

	return conn, nil
}
```
