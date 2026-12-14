## Synchronization Mechanisms

The threads library provides three synchronization mechanisms:

- **Mutexes**. Mutual exclusion – blocking access to variables from other threads. This guarantees exclusive access of a single thread to a variable or a set of variables.

- **Joins**. A thread waits until other threads finish.

- **Condition Variables**. While mutexes implement synchronization by controlling thread access to data, condition variables allow threads to synchronize based on the actual value of the data.
