build:
	@go build -o bin/main ./cmd/api

run: build
	@./bin/main



CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags="-s -w" o- bin/api ./cmd/api