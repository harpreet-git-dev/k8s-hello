FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY main.go .
RUN go mod init hello-app && go build -o hello-app .

FROM alpine:latest
WORKDIR /app
COPY --from=builder /app/hello-app .
EXPOSE 8080
CMD ["./hello-app"]
