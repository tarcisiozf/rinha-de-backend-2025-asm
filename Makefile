CFLAGS=-O2 -march=skylake -mtune=skylake -ffast-math -fomit-frame-pointer -fno-plt

asm-obj:
	gcc -c storage.s && \
	gcc -c objpool.s && \
	gcc -c channel.s && \
	gcc -c client.s && \
	gcc -c stack.s && \
	gcc -c lb.s && \
	gcc -c main.s

build: asm-obj
	gcc $(CFLAGS) -o server storage.o channel.o objpool.o client.o stack.o main.o -luring

build-lb: asm-obj
	gcc $(CFLAGS) -o lb objpool.o lb.o -luring

run:
	docker compose up --build

docker-build:
	docker build --no-cache -t rinha-asm .

docker-publish: docker-build
	docker tag rinha tarcisiozf/rinha-de-backend-2025-asm:v2 && \
	docker push tarcisiozf/rinha-de-backend-2025-asm:v2