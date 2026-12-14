## Libraries for Working with Semaphores

```c
#include<sys/types.h>
#include<sys/ipc.h>
#include<sys/sem.h>

int semget(key_t key, int nsems, int semflg);
int semctl(int semid, int semnum, int cmd, ...);
int semop(int semid, struct sembuf *sops, size_t nsops);
```

- **semget()** - returns the System V semaphore set identifier associated with the **key** argument.
- **semctl()** with **cmd = SETVAL** - sets the value **semval** of the **semnum**-th semaphore in the set to **arg.val**.
- **semctl()** with **cmd = IPC_RMID** - removes the semaphore set.
- **semop()** - performs operations on selected semaphores from the set identified by **semid**.