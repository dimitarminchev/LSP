## Thread-Safe Code

**Thread-safe code** means that functions can be safely called simultaneously by multiple threads.

This means that there are no static or global variables that other threads can corrupt or read simultaneously. If static or global variables are used, they must be protected with mutexes, or the functions must be rewritten so that they do not use these variables.

In C, local variables are allocated on the stack. Therefore, any function that does not use static data or other shared resources is thread-safe.

Functions that are not thread-safe can be used by only one thread at a time, and the program must guarantee exclusive access to them.
