## Race Condition Problems

**Race conditions**: although in the source code the operations are arranged in the order in which you want them to be executed, threads are scheduled by the operating system and are executed in an unpredictable order. It cannot be assumed that threads are executed in the order in which they were created.

It is also possible for them to run at different speeds. When threads run concurrently (racing to finish), they can produce unexpected results.

**Mutexes** and **joins** must be used to achieve a predictable order of execution and a predictable result.
