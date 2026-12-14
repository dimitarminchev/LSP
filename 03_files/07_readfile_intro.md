## Reading File Contents

The **unistd.h** library contains a method for reading from a file:

```c
#include <unistd.h>
ssize_t read(int fd, void *buf, size_t len);
```

- Each call reads up to **len** bytes into **buf** from the current position in the file referenced by the file descriptor **fd**.
- On success, it returns the number of bytes written to **buf**.
- On error, it returns -1, and error information is written to **errno**.

Actually, a call to the read method can lead to different results:
- Returns a value equal to **len**, and all read bytes are stored in **buf**. The result is as expected.
- Returns a value less than **len** but greater than zero. The read bytes are stored in **buf**. This can happen because a signal interrupted the read in the middle, an error occurred in the middle of reading, more than zero but fewer than **len** bytes were available, or EOF was reached before **len** bytes were read. Reissuing the read (with correspondingly updated **buf** and **len** values) will read the remaining bytes into the rest of the buffer or indicate the cause of the problem.
- Returns a value of 0. This indicates **EOF**. There is nothing to read.
- The method call blocks because no data is available. This does not happen in non-blocking mode.
- Returns -1 and the error is **EINTR**. This indicates that a signal was received before any bytes were read.
- Returns -1 and the error is **EAGAIN**. This indicates that the read would block because no data is currently available. This only happens in non-blocking mode.
- Returns -1 and the error is other than **EINTR** and **EAGAIN**. This indicates a more serious error.
