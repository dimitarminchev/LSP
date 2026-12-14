## Семафорен сървър

Използвайте 2 семафора: първият показва, че сървърът трябва да чете, а вторият – че клиентът трябва да чете. Генерирайте ключ от файла **semaphore-server**, а при грешка излезте. Заделете и прикрепете споделената памет и запишете **"Hello!"** в нея. Освободете семафора на клиента. Докато текущото съобщение не е **"q"**: заявете ресурса на сървърния семафор; ако текущото съобщение не е **"q"**, запишете **"Ok!"** в паметта и освободете клиента. Отделете и премахнете споделената памет и семафорите.

### semaphore-server.c
```c
#include<sys/types.h>
#include<sys/ipc.h>
#include<sys/shm.h>
#include<sys/sem.h>
#include<stdio.h>
#include<stdlib.h>
#include<string.h>
#include"semaphore-types.h"

int main(int argc, char ** argv)
{
  key_t key = ftok(FTOK_FILE, 1);
  if (key == -1)
  {
     printf("Error ftok.\n");
     return EXIT_FAILURE; // -1
  }

  int shmid = shmget(key, sizeof(struct memory_block), 0666 | IPC_CREAT);
  if(shmid == -1)
  {
    printf("Error shmget.\n");
    return EXIT_FAILURE; // -1
  }

  int semid = semget(key, 2, 0666 | IPC_CREAT);
  if(semid == -1)
  {
    printf("Error semget.\n");
    return EXIT_FAILURE; // -1
  }

  struct sembuf buf[2];
  buf[0].sem_num = 0;
  buf[0].sem_flg = SEM_UNDO;
  buf[1].sem_num = 1;
  buf[1].sem_flg = SEM_UNDO;
  semctl(semid, 0, SETVAL, 0);

  struct memory_block * mb;
  mb = (struct memory_block *) shmat(shmid, 0, 0);
  strcpy(mb->string, "Hello!");
  buf[0].sem_op = -1;
  buf[1].sem_op = 1;
  semop(semid, (struct sembuf*) &buf[1], 1);

  while (strcmp("q\n", mb->string) != 0)
  {
     semop(semid, (struct sembuf*) &buf, 1);
     printf("Client: %s\n", mb->string);
     if (strcmp("q\n", mb->string) != 0)
     strcpy(mb->string, "Ok!");
     buf[0].sem_op = -1;
     buf[1].sem_op = 1;
     semop(semid, (struct sembuf*) &buf[1], 1);
  }

  printf("Server exit.\n");
  shmdt((void *) mb);
  shmctl(shmid, IPC_RMID, 0);
  semctl(semid, 2, IPC_RMID);

  return EXIT_SUCCESS; // 0
}
```

Компилирайте и стартирайте програмата:
```
gcc semaphore-server.c -o semaphore-server
./semaphore-server
```