# Metrics Template

Template for `internal/{feature}/metric.go`.

## Variables
- `{{FEATURE}}` — Feature name (e.g., `user`)

## Template

```go
package {{FEATURE}}

import "github.com/prometheus/client_golang/prometheus"

var (
	{{FEATURE}}sCreatedTotal = prometheus.NewCounter(prometheus.CounterOpts{
		Name: "{{FEATURE}}s_created_total",
		Help: "Total number of {{FEATURE}}s created",
	})

	{{FEATURE}}sDeletedTotal = prometheus.NewCounter(prometheus.CounterOpts{
		Name: "{{FEATURE}}s_deleted_total",
		Help: "Total number of {{FEATURE}}s deleted",
	})

	RequestDuration = prometheus.NewHistogramVec(prometheus.HistogramOpts{
		Name:    "http_request_duration_seconds",
		Help:    "HTTP request duration in seconds",
		Buckets: prometheus.DefBuckets,
	}, []string{"method", "path"})
)

func RegisterMetrics() {
	prometheus.MustRegister({{FEATURE}}sCreatedTotal)
	prometheus.MustRegister({{FEATURE}}sDeletedTotal)
	prometheus.MustRegister(RequestDuration)
}
```
