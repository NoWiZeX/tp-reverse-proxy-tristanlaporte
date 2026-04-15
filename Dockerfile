FROM golang:1.25-alpine AS builder

COPY . /app
WORKDIR /app

RUN go build

FROM alpine
WORKDIR /app
COPY --from=builder /app/reverse-proxy .
COPY certs/ certs/
EXPOSE 4443
CMD ["./reverse-proxy"]