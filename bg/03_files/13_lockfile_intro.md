## Заключване на файлове

Използвайте метода **fcntl()**, на който се подава указател към структура **flock**. Това извикване манипулира файловия дескриптор **fd** в зависимост от командата **cmd**:

- За да заключите блок от файл, използвайте **F_SETLK**.
- Ако блокът вече е заключен, използвайте **F_GETLK**, за да получите информация за процеса, който го е заключил.
- За да отключите блок от файл, използвайте **F_SETLK**, но задайте **flock.l_type = F_UNLCK**.

```c
#include <fcntl.h>
int fcntl(int fd, int cmd, struct flock *lock);
```

Структурата **flock**:
```c
struct flock {
   ...
   short l_type;   // F_RDLCK, F_WRLCK, F_UNLCK
   short l_whence; // SEEK_SET, SEEK_CUR, SEEK_END
   
   off_t l_start;  // Starting offset for lock
   off_t l_len;    // Number of bytes to lock
   
   pid_t l_pid;    // PID of process blocking our lock
   ...
}
```
