## Executing a Command

```c
#include<unistd.h>
int execl (const char *path, const char *arg, ...);
int execlp (const char *file, const char *arg, ...);
int execle (const char *path, const char *arg, ..., char *const envp[]);
int execv (const char *path, char *const argv[]);
int execvp (const char *file, char *const argv[]);
int execve (const char *filename, char * const argv[], char *const envp[]);
```

Useful notes:
- **l** and **v** indicate whether arguments are provided via a list or an array (vector).
- **p** means that the file is searched for in the directories listed in the user's **PATH** environment variable. The **p** variants can specify only the file name, as long as the file is located in one of these directories.
- **e** indicates that a new environment is also provided for the new process.

### Error Values
On success, the system calls do not return (the current program is replaced by the new one). On failure, they return -1 and set **errno** to one of the following values:

| Value    | Information                                                                                                                                                                                                         |
|----------|------------------------------------------------------------------------------------------------|
| E2BIG    | The total number of bytes in the provided arguments (arg) or the environment (envp) is too large. |
| EACCES   | The process does not have permission to search a component of the path; the path is not a regular file; the target file is not marked as executable; or the file system on which the path or file resides is not mounted as executable. |
| EFAULT   | The given pointer is not valid. |
| EIO      | A low-level input/output error occurred (this is bad). |
| EISDIR   | The final component of the path or the interpreter is a directory. |
| ELOOP    | The system encountered too many symbolic links while resolving the path. |
| EMFILE   | The calling process has reached its limit of open files. |
| ENFILE   | The system-wide limit on open files has been reached. |
| ENOENT   | The path or file does not exist, or a needed shared library does not exist. |
| ENOEXEC  | The path or file is an invalid program or is intended for a different architecture. |
| ENOMEM   | There is not enough kernel memory to execute a new program. |
| ENOTDIR  | A component of the path (other than the last one) is not a directory. |
| EPERM    | The file system on which the path or file resides is mounted with the nosuid option, the user is not root, and the path or file has the suid or sgid bit set. |
| ETXTBSY  | The file is open for writing by another process. |