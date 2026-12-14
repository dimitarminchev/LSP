## Signal Management

| Method        | Description                                                                                |
|---------------|--------------------------------------------------------------------------------------------|
| sigemptyset() | initializes an empty signal set with all signals excluded from the set.                    |
| sigfillset()  | initializes a full signal set including all signals.                                       |
| sigaddset()   | adds a signal to a set.                                                                    |
| sigdelset()   | removes a signal from a set.                                                               |
| sigprocmask() | retrieves and/or changes the signal mask of the calling thread.                            |
| sigaction()   | changes the action of a signal.                                                            |
| sigwait()     | waits for a signal.                                                                        |
| strsignal()   | returns a string describing the signal.                                                    |

```c
#include <signal.h>

int sigemptyset (sigset_t *set);
int sigaddset (sigset_t *set, int signo);
int sigprocmask (int how, const sigset_t *set, sigset_t *oldset);

int sigaction (int signo, const struct sigaction *act, struct sigaction *oldact);

struct sigaction {
  void (*sa_handler)(int);
  void (*sa_sigaction)(int, siginfo_t *, void *);
  sigset_t sa_mask;
  int sa_flags;
  void (*sa_restorer)(void);
};
```

**sigemptyset()** initializes the signal set **set** by marking it as empty (all signals are excluded from the set).

**sigaddset()** adds the signal **signo** to the set **set**, while **sigdelset()** removes the signal **signo** from the set **set**. Both functions return 0 on success or -1 on error, in which case **errno** is set to **EINVAL**, which means that **signo** is an invalid signal identifier.

The behavior of **sigprocmask()** depends on the value of the **how** parameter, which can be one of the following:

| Field       | Description                                                      |
|-------------|------------------------------------------------------------------|
| SIG_SETMASK | The signal mask of the calling process is set to **set**.        |
| SIG_BLOCK   | Signals are added to the signal mask of the calling process.     |
| SIG_UNBLOCK | Signals are removed from the signal mask of the calling process. |

The **sigaction** structure:

| Field        | Description                                                                                                                    |
|--------------|-------------|
| sa_handler   | Address of the handler function, or SIG_IGN, or SIG_DFL |
| sa_mask      | Signals to block during handling |
| sa_flags     | Additional flags, such as SA_RESETHAND |
| SA_RESETHAND | Enables "one-shot" mode. The behavior of the given signal returns to the default after the handler function returns. |

Calling **sigaction()** changes the behavior of the signal identified by **signo**, which can be any value except those associated with **SIGKILL** and **SIGSTOP**. If **act** is not NULL, the system call changes the current signal behavior as specified in **act**. If **oldact** is not NULL, the system call stores in **oldact** the previous behavior of the signal (or the current one, if **act** is NULL).
