## Thread Exit

A thread can specify which functions are to be called when it exits. These functions are known as **thread cleanup handlers**. More than one cleanup handler can be registered for each thread. The handlers are pushed onto a **stack**, which means that they are executed in the reverse order of their addition.

When a thread is cancelled or terminates by calling **pthread_exit()**, all registered cleanup handlers are popped from the stack and executed in the reverse order of their addition.
