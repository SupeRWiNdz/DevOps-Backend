FROM golang:1.21-alpine

RUN apk add --no-cache curl

WORKDIR /app

COPY go.mod ./
RUN go mod download

COPY *.go ./

RUN go build -o /backend

EXPOSE 8080

CMD ["/backend"]