## Daemon Skeleton

Steps required to daemonize a process:

1. Fork the parent process (_We use: **fork**_) and let it terminate. Since the parent process has terminated, the child process continues to run in the background.
2. Create a new session (_We use: **setsid**_). The calling process becomes the leader of the new session and the leader of the new process group. The process is now detached from its controlling terminal (CTTY).
3. Catch the signals by ignoring and/or handling them.
4. Fork again (_We use: **fork**_) and let the parent process terminate to ensure that the process is no longer a session leader. (_Only session leaders can acquire a controlling terminal (TTY) again._)
5. Change the working directory of the daemon (_We use: **chdir**_), usually to **/**.
6. Change the file mode creation mask according to the needs of the daemon (_We use: **umask**_).
7. Close all open file descriptors that may have been inherited from the parent process (_We use: **close**_).

### daemonize.c
```c
/*
 * daemonize.c
 * This example daemonizes a process, writes a few log messages,
 * sleeps 20 seconds and terminates afterwards.
 * This is an answer to the stackoverflow question:
 * https://stackoverflow.com/questions/17954432/creating-a-daemon-in-linux/17955149#17955149
 * Fork this code: https://github.com/pasce/daemon-skeleton-linux-c
 */

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <syslog.h>

static void skeleton_daemon()
{
    pid_t pid;

    /* Fork off the parent process */
    pid = fork();

    /* An error occurred */
    if (pid < 0)
        exit(EXIT_FAILURE);

    /* Success: Let the parent terminate */
    if (pid > 0)
        exit(EXIT_SUCCESS);

    /* On success: The child process becomes session leader */
    if (setsid() < 0)
        exit(EXIT_FAILURE);

    /* Catch, ignore and handle signals */
    //TODO: Implement a working signal handler */
    signal(SIGCHLD, SIG_IGN);
    signal(SIGHUP, SIG_IGN);

    /* Fork off for the second time*/
    pid = fork();

    /* An error occurred */
    if (pid < 0)
        exit(EXIT_FAILURE);

    /* Success: Let the parent terminate */
    if (pid > 0)
        exit(EXIT_SUCCESS);

    /* Set new file permissions */
    umask(0);

    /* Change the working directory to the root directory */
    /* or another appropriate directory */
    chdir("/");

    /* Close all open file descriptors */
    int x;
    for (x = sysconf(_SC_OPEN_MAX); x>=0; x--)
    {
        close (x);
    }

    /* Open the log file */
    openlog ("firstdaemon", LOG_PID, LOG_DAEMON);
}

int main()
{
    skeleton_daemon();

    while (1)
    {
        //TODO: Insert daemon code here.
        syslog (LOG_NOTICE, "First daemon started.");
        sleep (20);
        break;
    }

    syslog (LOG_NOTICE, "First daemon terminated.");
    closelog();

    return EXIT_SUCCESS;
}
```

Compile and run the program:
```
gcc daemonize.c -o daemonize
./daemonize
```

The daemon writes its messages to the system log:
```
journalctl -t firstdaemon
```

### Sources
1. [How to Create a Daemon in C?](https://nullraum.net/how-to-create-a-daemon-in-c/)
2. [Basic skeleton of a linux daemon written in C](https://github.com/pasce/daemon-skeleton-linux-c)
