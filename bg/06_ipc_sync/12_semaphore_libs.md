## Библиотеки за работа със семафори

```c
#include<sys/types.h>
#include<sys/ipc.h>
#include<sys/sem.h>

int semget(key_t key, int nsems, int semflg);
int semctl(int semid, int semnum, int cmd, ...);
int semop(int semid, struct sembuf *sops, size_t nsops);
```

- **semget()** - връща System V идентификатор на семафорно множество, свързано с аргумента **key**.
- **semctl()** с **cmd = SETVAL** - задава стойността **semval** на **semnum**-тия семафор в множеството да бъде равна на **arg.val**.
- **semctl()** с **cmd = IPC_RMID** - премахва семафора.
- **semop()** - изпълнява операции върху избрани семафори от множеството, идентифицирано чрез **semid**.