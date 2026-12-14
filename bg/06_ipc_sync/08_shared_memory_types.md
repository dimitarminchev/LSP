## Определяне на общите данни

Определете файла **FTOK_FILE**, от който се генерира ключът на споделената памет. Дефинирайте структурата на споделената памет **memory_block**:
- **server_lock** е **BUSY**, когато сървърът използва паметта, и **FREE** в противен случай.
- **client_lock** е **BUSY**, когато клиентът използва паметта, и **FREE** в противен случай.
- **turn** е **CLIENT**, когато се чака съобщение от клиента.
- **turn** е **SERVER**, когато се чака съобщение от сървъра.
- **read_last** е **CLIENT**, когато последното съобщение е обработено от клиента.
- **read_last** е **SERVER**, когато последното съобщение е обработено от сървъра.
- **string** съдържа текущото съобщение.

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
