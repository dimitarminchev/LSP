## Defining the Common Data

Define the file **FTOK_FILE**, from which the shared memory key is generated. Define the shared memory structure **memory_block**:
- **server_lock** is **BUSY** when the server is using the memory, and **FREE** otherwise.
- **client_lock** is **BUSY** when the client is using the memory, and **FREE** otherwise.
- **turn** is **CLIENT** when waiting for a message from the client.
- **turn** is **SERVER** when waiting for a message from the server.
- **read_last** is **CLIENT** when the last message has been processed by the client.
- **read_last** is **SERVER** when the last message has been processed by the server.
- **string** holds the current message.

### shared-memory-types.h
```c
#ifndef SHMEM_TYPES
#define SHMEM_TYPES

#define FTOK_FILE "./shared-memory-server"

#define MAX_LEN 512
#define FREE 1
#define BUSY 0
#define SERVER 1
#define CLIENT 0

struct memory_block
{
  int server_lock;
  int client_lock;
  int turn;
  int read_last;
  char string[MAX_LEN];
};

#endif
```
