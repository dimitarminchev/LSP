## When is Locking Necessary?

![07_1.png](07_1.png)

In the example above, a mutex should be used to lock the balance (_Variable: balance_) while a thread is using this shared data resource.

![07_2.png](07_2.png)

In the example above, thread 1 locks the balance resource (_Variable: balance_) and thread 2 is blocked until the mutex is released.
