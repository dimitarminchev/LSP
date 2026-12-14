## Sockets in Linux

Most inter-process communications use the client-server model. One of the two processes, called the **client**, connects to the other process, called the **server**, typically with a request for information. Each side of this bidirectional communication can be represented by a **socket**. The client and server processes each create their own socket.

### Socket Types

**Unix domain socket** is an endpoint for exchanging data between processes running on the same operating system.

**Network socket** is an endpoint for sending or receiving data between hosts in a computer network.

### Network Socket Types
Sockets support the transmission of reliable **streams** of bytes, as well as unordered and unreliable transmission of **datagrams**. Stream sockets view communication as a continuous stream of characters, while datagram sockets must read entire messages at once.

### Communication via Datagram Socket

![sockets_dgram.png](sockets_dgram.png) 

### Communication via Stream Socket

![sockets_stream.png](sockets_stream.png) 
