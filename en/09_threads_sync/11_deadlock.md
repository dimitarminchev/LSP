## Deadlock

A **deadlock** occurs when a mutex is locked and never released (unlocked).

This causes the execution of the program to stop for an indefinite time. A deadlock can also be caused by incorrect application logic or by incorrect use of thread joining (**joins**).

Be careful when using two or more mutexes in the same section of code. If the first call to **pthread_mutex_lock()** succeeds, and the second call to **pthread_mutex_lock()** blocks because another thread holds the second mutex, the first mutex may eventually block access to the data for all other threads, including the thread that holds the second mutex.

Threads can wait indefinitely for a resource to be released, which leads to a deadlock. It is best to use **pthread_mutex_trylock()** and, on failure, release the acquired resources and wait before trying again.
