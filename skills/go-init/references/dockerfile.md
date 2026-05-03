# Dockerfile Template

Multi-stage Docker build for Go applications.

## Variables
- `{{BINARY}}` — Binary name (e.g., `myapp`)
- `{{GO_VERSION}}` — Go version (e.g., `1.23`)

## Template

```dockerfile
FROM golang:{{GO_VERSION}}-bookworm AS base

RUN apt-get update && \
    apt-get install -y --no-install-recommends make && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

FROM base AS install

WORKDIR /app

COPY ./go.mod .
COPY ./go.sum .

COPY . .
RUN go mod download

RUN make build-cli
RUN make build

FROM debian:bookworm-slim AS final

RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates tzdata jq curl && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

COPY --from=install /app/bin/{{BINARY}} ./{{BINARY}}
COPY --from=install /app/bin/{{BINARY}}-cli ./{{BINARY}}-cli
COPY --from=install /app/migrations ./migrations

RUN groupadd -r app && useradd -r -g app app

USER app

CMD [ "./{{BINARY}}" ]
```
