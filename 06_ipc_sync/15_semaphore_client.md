## Семафорен клиент

Използвайте 2 семафора: първият показва, че сървърът трябва да чете, а вторият – че клиентът трябва да чете. Генерирайте ключ от файла **semaphore-server**, а при грешка излезте. Прикрепете споделената памет. Докато текущото съобщение не е **"q"**: заявете ресурса на клиентския семафор и отпечатайте съобщението; прочетете нов ред от клавиатурата в споделената памет; освободете семафора на сървъра. Отделете споделената памет.

### semaphore-client.c
```c
#include <sys/types.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <sys/sem.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "semaphore-types.h"

int main(int argc, char * argv[])
{
  key_t key = ftok(FTOK_FILE, 1);
  if (key == -1)
  {
     printf("Error ftok.\n");
     return EXIT_FAILURE; // -1
  }

  int shmid = shmget(key, sizeof(struct memory_block), 0666);
  if (shmid == -1)
  {
     printf("Error shmget.\n");
     return EXIT_FAILURE; // -1
  }

  int semid = semget(key, 2, 0666);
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
  buf[1].sem_op = -1;

  struct memory_block * mb;
  mb = (struct memory_block *) shmat(shmid, 0, 0);

  while (strcmp("q\n", mb->string) != 0)
  {
    semop(semid, (struct sembuf*) &buf[1], 1);
    printf("Server: %s\n", mb->string);
    int i = 0;
    while ((i < (MAX_LEN - 1)) && ((mb->string[i++] = getchar()) != '\n') );
    mb->string[i] = '\0';
    buf[0].sem_op = 1;
    buf[1].sem_op = -1;
    semop(semid, (struct sembuf*) &buf, 1);
  }

  printf("Client exits\n");
  shmdt((void *) mb);
  
  return EXIT_SUCCESS; // 0
}
```

Компилирайте и стартирайте програмата:
```
gcc semaphore-client.c -o semaphore-client
./semaphore-client
```