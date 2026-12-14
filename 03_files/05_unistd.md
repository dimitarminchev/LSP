## Library for Working with Files

The **unistd.h** library contains methods for working with files (the declaration of **open()** and the flags are in **fcntl.h**):

```c
#include <fcntl.h>
#include <unistd.h>
int open(const char *name, int flags);
int open(const char *name, int flags, mode_t mode);
int close(int fd);
```

The **flags** parameter is a bitmask defining the following:

| Flag        | Information                                                        |
| ----------- | ------------------------------------------------------------------ |
| O_APPEND    | The file will be opened in append mode.                            |
| O_ASYNC     | A SIGIO signal is generated when the file can be read or written.  |
| O_CREAT     | If the file does not exist, it is created.                         |
| O_DIRECT    | Opens the file for direct input/output.                            |
| O_DIRECTORY | If **name** is not a directory, an error is returned.              |
| O_EXCL      | If O_CREAT is set and the file exists, an error is returned.       |
| O_LARGEFILE | Allows opening files larger than 2 GB.                             |
| O_NOCTTY    | If **name** is a terminal, it does not become the controlling terminal of the process. |
| O_NOFOLLOW  | If **name** is a symbolic link, an error is returned.              |
| O_NONBLOCK  | If possible, the file is opened in non-blocking mode.              |
| O_SYNC      | The file will be opened for synchronous input/output.              |
| O_TRUNC     | If the file exists, it is truncated to zero length.                |

In case the **O_CREAT** flag is set, the **mode** parameter is a bitmask composed of the following values:

|         |         |         |         |
| ------- | ------- | ------- | ------- |
| S_IRWXU | S_IXUSR | S_IWGRP | S_IROTH |
| S_IRUSR | S_IRWXG | S_IXGRP | S_IWOTH |
| S_IWUSR | S_IRGRP | S_IRWXO | S_IXOTH |
