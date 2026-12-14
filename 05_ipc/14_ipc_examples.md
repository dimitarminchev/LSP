## Inter-Process Communication Exercise
Practice the materials from the topic by implementing the projects presented below.

### Reverse Encryptor Decryptor

Let's define "Reverse Encryption" (**RE**) as a technique for protecting text messages in which the text of the messages is reversed before they are sent further. Write a program **reverse-encryptor-decryptor.c** that has two processes communicating via an **anonymous pipe**. 

The following rules apply to both processes:
- The **parent process** must read text from the keyboard, then apply the RE technique and send the encoded message to the **child process**.
- The **child process** must wait for incoming messages, print the encoded messages to the screen, then decode them and store them in the file **reverse-encryptor-decryptor.log**.

### Encrypted Chat

Write a pair of programs: a server (**encrypted-chat-server.c**) and a client (**encrypted-chat-client.c**). The server should mimic the behavior of the **parent process** from the previous task, and the client – that of the **child process**. The programs should use a **named pipe** as their communication method.
