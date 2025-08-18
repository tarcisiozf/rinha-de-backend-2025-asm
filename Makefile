CFLAGS=-O3 -march=skylake -mtune=skylake -pipe -ffast-math -fomit-frame-pointer -fno-plt

clean:
	rm -f *.o server lb

asm-obj: clean
	gcc -c db.s && \
	gcc -c arena.s && \
	gcc -c async_client.s && \
	gcc -c stack.s && \
	gcc -c lb.s && \
	gcc -c shmem.s && \
	gcc -c main.s

compat: compat_iso23.c
	gcc -c -O2 compat_iso23.c -o compat.o

build: asm-obj compat
	gcc $(CFLAGS) -o server db.o arena.o async_client.o stack.o shmem.o compat.o main.o

build-lb: asm-obj
	gcc $(CFLAGS) -o lb arena.o stack.o lb.o -luring

run:
	docker compose up --build --abort-on-container-exit --remove-orphans

docker-build:
	docker build --no-cache -t rinha-asm .

docker-publish: docker-build
	docker tag rinha tarcisiozf/rinha-de-backend-2025-asm:v2 && \
	docker push tarcisiozf/rinha-de-backend-2025-asm:v2

post:
	UUID=$$(uuid) && \
	echo $$UUID && \
	curl -X POST http://localhost:9999/payments \
      -H "Content-Type: application/json" \
      -d "{\"correlationId\":\"$$UUID\",\"amount\":19.9}"

summary:
	curl -X GET http://localhost:9999/payments-summary

summary-range:
	curl -X GET "http://localhost:9999/payments-summary?from=2025-08-02T16:40:48.000Z&to=2025-08-02T16:41:41.000Z"