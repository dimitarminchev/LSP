## Waiting for Signals

```c
#include<signal.h>
int sigwait(const sigset_t *set, int *sig);
```

The **sigwait()** function suspends execution of the calling thread until one of the signals in the set **set** becomes pending. The function accepts the signal (removes it from the list of pending signals) and returns the signal number in **sig**. On success, **sigwait()** returns 0, and on error it returns a positive number – the error number.

### Signal Wait Example

Initialize a signal set that contains only **SIGINT**, and block the signals in this set. Print the process identifier (**pid**). Wait for an incoming **SIGINT** signal (**Ctrl+C**) and print an appropriate message. If an error occurs, terminate the program.

### signal-wait.c
```c
#include <stdio.h>
#include <stdlib.h>
#include <signal.h>
#include <unistd.h>

int main(int argc, char ** argv)
{
   int sig;
   sigset_t newset;
   sigemptyset(&newset);
   sigaddset(&newset, SIGINT); // Ctrl + C
   sigprocmask(SIG_BLOCK, &newset, 0);

   printf("My pid is %i\n", getpid());
   printf("Waiting...\n");

   while(!sigwait(&newset, &sig))
   {
     printf("SIGINT received\n");
     return EXIT_SUCCESS; // 0
   }

   return EXIT_FAILURE; // -1
}
```

Compile and run the program:
```
gcc signal-wait.c -o signal-wait
./signal-wait
```