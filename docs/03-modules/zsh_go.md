# Go module

This document covers the Go setup in [modules/.zsh_go](../../modules/.zsh_go).

## Main behavior

- `GOPATH` defaults to `~/.go` (set in `.zshrc`, respected if already defined)
- `GOBIN` defaults to `$GOPATH/bin`
- `GOBIN` is appended to `PATH` whenever the directory exists, so installed Go tools keep working even when the `go` toolchain itself is not installed

## Setup

```bash
# install Go (system package or mise), then reload the shell
exec zsh
go version
go install golang.org/x/tools/gopls@latest   # lands in ~/.go/bin, already on PATH
```
