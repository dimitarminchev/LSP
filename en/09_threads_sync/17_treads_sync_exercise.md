## Thread Synchronization Exercise

Practice the materials from the topic by implementing the project presented below.

### AdvancedChat

Modify the pair of network server/client programs from the previous topic with the following changes:

- The server should support an additional optional argument **-p**, which, if present, specifies that the communication will take place in the so-called **polite mode**. In this mode, the server should accept client messages in rounds: when a client sends a message, the next message from the same client will not be processed until all other connected clients have sent their messages. If necessary, you can change the communication protocol between the clients and the server.

- The server should store the chat history in the file **chat.log**.
