## Displaying Signal Information

Define a signal handler function for **SIGTERM**. Initialize a set containing all signals except **SIGTERM** and block the signals in it. Set the function as the handler of the **SIGTERM** signal. Print the process identifier (**pid**). Wait for incoming signals and print appropriate messages for them. If an error occurs, terminate the program.

### signal-info.c
```c
#include<stdio.h>
#include<stdlib.h>
#include<signal.h>
#include<string.h>
#include<unistd.h>

void signal_handler(int sig)
{
  printf("Signal %i: %s\n", sig, strsignal(sig));
  exit(EXIT_SUCCESS); // 0
}

int main(int argc, char* argv[])
{
  int sig;
  struct sigaction sa;
  sigset_t sset;
  sigfillset(&sset);
  sigdelset(&sset, SIGTERM);
  sigprocmask(SIG_SETMASK, &sset, 0);
  sa.sa_handler = signal_handler;
  sigaction(SIGTERM, &sa, 0);

  printf("My pid is %i\n", getpid());

  while(!sigwait(&sset, &sig))
  {
    printf("Signal %i: %s\n", sig, strsignal(sig));
  }

  return EXIT_FAILURE; // -1
}
```

Compile and run the program:
```
gcc signal-info.c -o signal-info
./signal-info
```