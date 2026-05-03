# Feature Repository Template

Template for `internal/{feature}/repository.go`.

## Variables
- `{{FEATURE}}` — Feature name (e.g., `user`)
- `{{FEATURE_CAP}}` — Capitalized feature name (e.g., `User`)
- `{{DB_PARAM}}` — SQL parameter placeholder (`?` for MySQL, `$1` for Postgres)

## Template

```go
package {{FEATURE}}

import (
	"context"
	"database/sql"
)

type Repository struct {
	db *sql.DB
}

func NewRepository(db *sql.DB) *Repository {
	return &Repository{db: db}
}

func (r *Repository) Create(ctx context.Context, {{FEATURE}} *Model) error {
	query := `INSERT INTO {{FEATURE}}s (username, email, password_hash) VALUES ({{DB_PARAM}}, {{DB_PARAM}}, {{DB_PARAM}})`
	result, err := r.db.ExecContext(ctx, query, {{FEATURE}}.Username, {{FEATURE}}.Email, {{FEATURE}}.PasswordHash)
	if err != nil {
		return err
	}

	id, err := result.LastInsertId()
	if err != nil {
		return err
	}
	{{FEATURE}}.ID = id
	return nil
}

func (r *Repository) GetByID(ctx context.Context, id int64) (*Model, error) {
	query := `SELECT id, username, email, password_hash, created_at, updated_at FROM {{FEATURE}}s WHERE id = {{DB_PARAM}}`
	{{FEATURE}} := &Model{}
	err := r.db.QueryRowContext(ctx, query, id).Scan(
		&{{FEATURE}}.ID, &{{FEATURE}}.Username, &{{FEATURE}}.Email, &{{FEATURE}}.PasswordHash, &{{FEATURE}}.CreatedAt, &{{FEATURE}}.UpdatedAt,
	)
	if err == sql.ErrNoRows {
		return nil, Err{{FEATURE_CAP}}NotFound
	}
	if err != nil {
		return nil, err
	}
	return {{FEATURE}}, nil
}

func (r *Repository) GetByEmail(ctx context.Context, email string) (*Model, error) {
	query := `SELECT id, username, email, password_hash, created_at, updated_at FROM {{FEATURE}}s WHERE email = {{DB_PARAM}}`
	{{FEATURE}} := &Model{}
	err := r.db.QueryRowContext(ctx, query, email).Scan(
		&{{FEATURE}}.ID, &{{FEATURE}}.Username, &{{FEATURE}}.Email, &{{FEATURE}}.PasswordHash, &{{FEATURE}}.CreatedAt, &{{FEATURE}}.UpdatedAt,
	)
	if err == sql.ErrNoRows {
		return nil, Err{{FEATURE_CAP}}NotFound
	}
	if err != nil {
		return nil, err
	}
	return {{FEATURE}}, nil
}

func (r *Repository) Update(ctx context.Context, {{FEATURE}} *Model) error {
	query := `UPDATE {{FEATURE}}s SET username = {{DB_PARAM}}, email = {{DB_PARAM}} WHERE id = {{DB_PARAM}}`
	_, err := r.db.ExecContext(ctx, query, {{FEATURE}}.Username, {{FEATURE}}.Email, {{FEATURE}}.ID)
	return err
}

func (r *Repository) Delete(ctx context.Context, id int64) error {
	query := `DELETE FROM {{FEATURE}}s WHERE id = {{DB_PARAM}}`
	_, err := r.db.ExecContext(ctx, query, id)
	return err
}
```
