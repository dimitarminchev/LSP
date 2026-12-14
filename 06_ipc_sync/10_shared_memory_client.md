## Клиент за споделена памет

Генерирайте ключ от файла **./shared-memory-server** (**ftok()**), а при грешка излезте. Получете достъп до споделената памет. Докато текущото съобщение не е **"q"**: заключете паметта за клиента и дайте ред на сървъра; изчакайте, докато сървърът използва паметта; ако сървърът е обработил последното съобщение, отбележете, че клиентът е обработил текущото съобщение, отпечатайте съобщението от сървъра, прочетете ред от клавиатурата и освободете заключването на клиента. Отделете споделената памет.

### shared-memory-client.c
```c
#include<string.h>
#include<stdlib.h>
#include<stdio.h>
#include<sys/types.h>
#include<sys/ipc.h>
#include<sys/shm.h>
#include "shared-memory-types.h"

int main(int argc, char ** argv)
{
  key_t key = ftok(FTOK_FILE, 1);
  if(key == -1)
  {
    printf("Error ftok.\n");
    return EXIT_FAILURE;
  }

  int shmid = shmget(key, sizeof(struct memory_block), 0666);
  if(shmid == -1)
  {
    printf("Error shmget.\n");
    return EXIT_FAILURE;
  }

  struct memory_block * mb;
  mb = (struct memory_block *) shmat(shmid, 0, 0);

  while(strcmp("q\n", mb->string) != 0)
  {
    int i = 0;
    mb->client_lock = BUSY;
    mb->turn = SERVER;
    while((mb->server_lock == BUSY) &&
          (mb->turn == SERVER));
    if(mb->read_last == SERVER)
    {
      mb->read_last = CLIENT;
      printf("Received: %s\n", mb->string);
      while( (i < (MAX_LEN - 1)) &&
             ((mb->string[i++] = getchar()) != '\n') );
      mb->string[i] = '\0';
      mb->client_lock = FREE;
    }
  }

  printf("Client exit.\n");
  shmdt((void*)mb);
  return EXIT_SUCCESS;
}
```

Компилирайте и стартирайте програмата:
```
gcc shared-memory-client.c -o shared-memory-client
./shared-memory-client
```