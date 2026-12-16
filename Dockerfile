# ---- build stage ----
FROM golang:1.23-alpine AS builder
WORKDIR /app
COPY go-app/go.mod ./
RUN go mod download
COPY go-app/ .
RUN CGO_ENABLED=0 GOOS=linux go build -o /server .

# ---- run stage ----
FROM alpine:3.20
RUN adduser -D -u 10001 app
USER app
COPY --from=builder /server /server
EXPOSE 8080
ENTRYPOINT ["/server"]
