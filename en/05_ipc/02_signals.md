## Signals

Signals are a mechanism for unidirectional asynchronous notifications. A signal can be sent from the kernel to a process, from a process to another process, or from a process to itself. Signals typically notify a process of some event, such as a segmentation fault (_segmentation fault_) or the user pressing the **Ctrl-C** key combination.

The Linux kernel supports around 30 signals (the exact number depends on the architecture).

Each signal is represented by a numeric constant and a text name. For example, **SIGHUP**, used to signal that the terminal has been closed (hangup), has a value of 1 on the i386 architecture.

With the exception of **SIGKILL** (which always terminates the process) and **SIGSTOP** (which always stops the process), processes can control what happens when they receive a signal.

They can accept the default action, which, depending on the signal, can be terminating the process, terminating the process and writing a memory dump (_core dump_), stopping the process, or no action at all. Alternatively, processes can explicitly choose to ignore or handle signals. Ignored signals have no effect.

For handled signals, a user-defined signal handler function is executed. The program jumps to this function as soon as the signal is received, and when the handler returns, program execution resumes from the interrupted instruction.
