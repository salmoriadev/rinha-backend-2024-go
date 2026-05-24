FROM golang:1.22-alpine AS build

WORKDIR /app
COPY go.mod ./
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o /bin/api .

FROM alpine:3.20

COPY --from=build /bin/api /api
EXPOSE 80
ENTRYPOINT ["/api"]
