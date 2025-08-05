FROM alpine:latest AS builder

RUN apk add --no-cache build-base liburing-dev linux-headers

WORKDIR /build

COPY . .

RUN make build

FROM alpine:latest

RUN apk add --no-cache liburing gcompat

WORKDIR /app

COPY --from=builder /build/server .

ENTRYPOINT ["./server"]
