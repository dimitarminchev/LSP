## Typical Use of Mutexes

A typical sequence when using a mutex is as follows:

- Create and initialize a mutex variable
- Several threads attempt to lock the mutex
- Only one succeeds, and that thread owns the mutex
- The owner thread performs some set of actions
- The owner unlocks the mutex
- Another thread acquires the mutex and repeats the process
- Finally, the mutex is destroyed

When several threads compete for a mutex, the losing threads block on that call, but it is possible to use the function **pthread_mutex_trylock()**, with which the losing threads will not be blocked.

When a mutex protects shared data, every thread that accesses this data must use the mutex. For example, if 4 threads update the same data, but only one of them uses a mutex, the data can still be corrupted.
