## Joining Threads

![Joining Threads](06_joining_threads.png) 

**pthread_join()** blocks the calling thread until the thread with identifier **threadid** terminates.

The programmer can obtain the value with which the thread terminated, if it was passed in the call to **pthread_exit()**.