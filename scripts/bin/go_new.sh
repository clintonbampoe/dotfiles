#!/bin/bash

# This script scaffolds a new go module
# check if a project name was provided
if [ -z "$1" ]; then
  echo "Usage: go_new <Project-name>"
  exit 1
fi

# Create directory, enter it and init Go module
mkdir -p "$1"
cd "$1" || exit
go mod init "$1"

# Create basic Makefile
cat <<'EOF' >Makefile
.DEFAULT_GOAL := build

fmt: 
	go fmt ./...
.PHONY:fmt

lint: fmt
	golint ./...
.PHONY:lint

vet: lint
	go vet ./...
.PHONY:vet

build: vet
	go build -o build/main main.go
.PHONY:build
EOF

# Create basic main.go file
cat <<'EOF' >main.go
package main 

import "fmt"

func main() {
  fmt.Println("Hello, Go!")
}
EOF

echo "Go project '$1' initialized"
