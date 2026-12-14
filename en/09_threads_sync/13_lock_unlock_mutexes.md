## Locking and Unlocking Mutexes

```c
#include <pthread.h>
int pthread_mutex_lock(pthread_mutex_t *mutex);
int pthread_mutex_trylock(pthread_mutex_t *mutex);
int pthread_mutex_unlock(pthread_mutex_t *mutex);
```

- **pthread_mutex_lock()** is used by a thread to acquire a lock on the specified mutex variable. If the mutex is already locked by another thread, this call will block the calling thread until the mutex is unlocked.

- **pthread_mutex_trylock()** will attempt to lock the mutex. However, if the mutex is already locked, the function will return immediately with the error code **EBUSY** (_busy_). This function can be useful for preventing deadlock.

- **pthread_mutex_unlock()** will unlock the mutex if called by the owning thread. Calling this function is required after a thread has finished using the protected data, if other threads are to acquire the mutex for their work with the protected data.