## Arquitetura

Single-threaded usando epoll, scheduling com heuristica feita a mão. Client http tambem feito usando epoll.

Summary:
Le o banco em memoria e faz sync entre instancias usando shared memory.

## Como rodar

```bash
make run
```