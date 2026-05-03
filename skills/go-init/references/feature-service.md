# Feature Service Template

Template for `internal/{feature}/service.go`.

## Variables
- `{{FEATURE}}` — Feature name (e.g., `user`)
- `{{FEATURE_CAP}}` — Capitalized feature name (e.g., `User`)

## Template

```go
package {{FEATURE}}

import (
	"context"

	"golang.org/x/crypto/bcrypt"
)

type Service struct {
	repo *Repository
}

func NewService(repo *Repository) *Service {
	return &Service{repo: repo}
}

func (s *Service) Create(ctx context.Context, req *CreateRequest) (*Model, error) {
	if err := ValidateCreate(req); err != nil {
		return nil, err
	}

	existing, _ := s.repo.GetByEmail(ctx, req.Email)
	if existing != nil {
		return nil, Err{{FEATURE_CAP}}AlreadyExists
	}

	hashedPassword, err := bcrypt.GenerateFromPassword([]byte(req.Password), bcrypt.DefaultCost)
	if err != nil {
		return nil, err
	}

	{{FEATURE}} := &Model{
		Username:     req.Username,
		Email:        req.Email,
		PasswordHash: string(hashedPassword),
	}

	if err := s.repo.Create(ctx, {{FEATURE}}); err != nil {
		return nil, err
	}

	{{FEATURE}}sCreatedTotal.Inc()
	return {{FEATURE}}, nil
}

func (s *Service) GetByID(ctx context.Context, id int64) (*Model, error) {
	return s.repo.GetByID(ctx, id)
}

func (s *Service) Update(ctx context.Context, id int64, req *UpdateRequest) (*Model, error) {
	if err := ValidateUpdate(req); err != nil {
		return nil, err
	}

	{{FEATURE}}, err := s.repo.GetByID(ctx, id)
	if err != nil {
		return nil, err
	}

	{{FEATURE}}.Username = req.Username
	{{FEATURE}}.Email = req.Email

	if err := s.repo.Update(ctx, {{FEATURE}}); err != nil {
		return nil, err
	}

	return {{FEATURE}}, nil
}

func (s *Service) Delete(ctx context.Context, id int64) error {
	if _, err := s.repo.GetByID(ctx, id); err != nil {
		return err
	}

	if err := s.repo.Delete(ctx, id); err != nil {
		return err
	}

	{{FEATURE}}sDeletedTotal.Inc()
	return nil
}
```
