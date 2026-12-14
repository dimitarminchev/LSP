## Seeking in Files and Sparse Files

```c
#include <stdio.h>
FILE *fopen(const char *pathname, const char *mode);
size_t fread(void *ptr, size_t size, size_t nmemb, FILE *stream);
int fseek(FILE *stream, long offset, int whence);
int fclose(FILE *stream);
```

- The behavior of **fseek()** depends on the **whence** argument: **SEEK_CUR**, **SEEK_END** or **SEEK_SET**.
- On success, **fseek()** returns 0, and the new file position can be obtained with **ftell()**.
- On error, it returns -1, and error information is written to **errno**.
- Seeking past the end of a file and then writing to it creates **holes** filled with zeros.
- Files with holes are called **sparse files**.
- Holes do not occupy physical disk space.
- **du** = estimate of the disk space used by the file.

| Argument | Description                                                                                                                                                       |
| -------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| SEEK_CUR | The new file position equals the current position plus the value **offset**, which can be negative, zero or positive. An **offset** of zero leaves the position unchanged. |
| SEEK_END | The new file position equals the file length plus the value **offset**, which can be negative, zero or positive. An **offset** of zero moves the position to the end of the file. |
| SEEK_SET | The new file position equals the value **offset**. An **offset** of zero moves the position to the beginning of the file.                                          |

More information: [Sparse Files](https://en.wikipedia.org/wiki/Sparse_file)
