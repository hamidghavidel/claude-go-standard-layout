# CLI Main Template

Template for `cmd/cli/main.go`.

## Variables
- `{{MODULE}}` — Go module path

## Template

```go
package main

import (
	"context"
	"log"

	"{{MODULE}}/cmd/cli/migrate"
	"github.com/spf13/cobra"
)

var root = &cobra.Command{
	Use:   "cli",
	Short: "command-Line interface",
	Run: func(cmd *cobra.Command, args []string) {
		log.Print("Hello!!")
	},
}

func init() {
	root.AddCommand(migrate.Root)
}

func main() {
	if err := root.ExecuteContext(context.Background()); err != nil {
		log.Fatal(err)
	}
}
```
