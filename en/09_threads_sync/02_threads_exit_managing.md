## Managing Thread Exit

```c
#include <pthread.h>
void pthread_cleanup_push(void (*routine)(void *), void *arg);
void pthread_cleanup_pop(int execute);
```

- The function **pthread_cleanup_push()** pushes the handler **routine** onto the top of the calling thread's stack of cleanup handlers. When the handler is invoked later, the variable **arg** will be passed to it as an argument.

- The function **pthread_cleanup_pop()** pops the handler from the top of the stack of cleanup handlers and optionally executes it, if the **execute** argument is nonzero.