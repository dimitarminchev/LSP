## Inter-Process Communication Methods

| Structure              | Information |
|------------------------|-------------|
| **File**               | A record stored on disk, or a record synthesized on demand by a file server, which can be accessed by multiple processes. |
| **Signal**             | A system message sent from one process to another, typically not used for data transfer but for remote control of a process. |
| **Socket**             | Data is sent over a network interface to another process on the same computer or to another computer on the network. Sockets are stream-oriented (TCP – data is written as a stream and requires formatting to preserve message boundaries) or, less commonly, message-oriented (UDP, SCTP). |
| **Unix domain socket** | Similar to an internet socket, but all communication occurs within the kernel. Domain sockets use the file system as their address space. Processes refer to a domain socket as an inode, and multiple processes can communicate through one socket. |
| **Message queue**      | A data stream similar to a socket, which usually preserves message boundaries. It is typically implemented by the operating system and allows multiple processes to read and write to the message queue without being directly connected to each other. |
| **Pipe**               | A unidirectional data channel. Data written to the write end of the pipe is buffered by the operating system until it is read from the read end of the pipe. Bidirectional data exchange between processes can be achieved by creating two pipes using standard input and output. |
| **Named pipe**         | A pipe implemented through a file in the file system instead of standard input and output. Multiple processes can read from and write to the file, using it as a buffer for the communication data. |
| **Shared memory**      | Multiple processes are given access to the same block of memory, which serves as a shared buffer through which the processes communicate with each other. |

More information: [Inter Process Communication](https://en.wikipedia.org/wiki/Inter-process_communication)
