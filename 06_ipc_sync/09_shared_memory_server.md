## Shared Memory Server

Generate a key from the file **./shared-memory-server** (**ftok()**), and exit on error. Allocate shared memory. Initialize the memory by giving the turn to the client, and write the message **"Hello"** to it. While the current message is not **"q"**: lock the memory for the server and give the turn to the client; wait while the client is using the memory; if the client has processed the last message, mark that the server has processed the current message, print the message from the client, reply with **"OK"** and release the server lock. Detach and remove the shared memory.

### shared-memory-server.c
```c
#include<stdio.h>
#include<stdlib.h>
#include<string.h>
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
   return EXIT_FAILURE; // -1
  }

  int shmid = shmget(key, sizeof(struct memory_block), 0666 | IPC_CREAT);
  if(shmid == -1)
  {
    printf("Error shmget.\n");
    return EXIT_FAILURE; // -1
  }

  struct memory_block * mblock;
  mblock = (struct memory_block *) shmat(shmid, 0, 0);
  mblock->turn = CLIENT;
  mblock->server_lock = FREE;
  mblock->client_lock = FREE;
  mblock->read_last = SERVER;
  strcpy(mblock->string, "Hello");

  while(strcmp("q\n", mblock->string) != 0)
  {
    mblock->server_lock = BUSY;
    mblock->turn = CLIENT;
    while((mblock->client_lock == BUSY) &&
          (mblock->turn == CLIENT));
    if(mblock->read_last == CLIENT)
    {
      mblock->read_last = SERVER;
      printf("Received: %s\n", mblock->string);
      if(strcmp("q\n", mblock->string) != 0)
       strcpy(mblock->string, "OK");
      mblock->server_lock = FREE;
    }
  }

  printf("Server exit.\n");
  shmdt((void*)mblock);
  shmctl(shmid, IPC_RMID, 0);
  return EXIT_SUCCESS;
}
```

Compile and run the program:
```
gcc shared-memory-server.c -o shared-memory-server
./shared-memory-server
```