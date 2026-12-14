## Mutexes

**Mutexes** are used to prevent data inconsistencies that can occur when multiple threads operate on the same memory area at the same time, or to prevent **race conditions** when a certain order of memory operations is expected.

A **race condition** often occurs when two or more threads need to perform operations on the same memory area, but the results of the computations depend on the order in which these operations are executed.

Mutexes are used to serialize access to shared resources such as memory. Whenever a global resource is accessed by more than one thread, the resource should have a mutex associated with it.
