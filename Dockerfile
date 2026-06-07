# Этап 1: Сборка приложения
FROM golang:1.22-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY *.go ./

RUN go build -o app .

# Этап 2: Финальный образ
FROM alpine:latest

WORKDIR /app

# Копируем бинарник
COPY --from=builder /app/app .

# Копируем файл базы данных (добавить эту строку)
COPY tracker.db .

CMD ["./app"]
