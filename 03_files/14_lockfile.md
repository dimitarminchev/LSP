## Заключване и запис във файл

Отворете за писане или създайте **./testlocks.txt**. Докато заключване на 64 байта от **offset** е неуспешно: получете и отпечатайте информация за процеса на заключване и преместете **offset** с още 64 байта. Преместете се на **offset** байта от началото на файла и запишете информацията за текущия процес. Изчакайте натискане на клавиш **Enter**. Отключете 64-те заключени байта, а при неуспех изведете грешка. Затворете файла.

### lockfile.c
```c
#include <stdio.h>
#include <unistd.h>
#include <fcntl.h>
#include <string.h>
int main(int argc, char * argv[])
{
  char str[64];
  memset(str, 32, 64);
  struct flock fi;
  sprintf(str, "Stored by process %i", getpid());
  int fd = open("testlocks.txt", O_RDWR | O_CREAT, 0644);
  fi.l_type = F_WRLCK;
  fi.l_whence = SEEK_SET;
  fi.l_start = 0;
  fi.l_len = 64;
  int off = 0; 
  while (fcntl(fd, F_SETLK, &fi) == -1)
  {
     fcntl(fd, F_GETLK, &fi);
     printf("bytes %i - %i blocked by process %i\n", off, off+64, fi.l_pid);
     off += 64;
     fi.l_start = off;
  }
  lseek(fd, off, SEEK_SET);
  write(fd, str, strlen(str));
  getchar();
  fi.l_type = F_UNLCK;
  if (fcntl(fd, F_SETLK, &fi) == -1) printf("ERROR while unlocking!\n");
  close(fd);
} 
```

Компилирайте и стартирайте програмата:
```
gcc lockfile.c -o lockfile
./lockfile
```
