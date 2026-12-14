## Using Named Pipes
The presented pair of programs implements a client-server chat application that demonstrates the use of named pipes.

### pipe-chat-server.c

Create a named pipe **./pipe-chat-fifo**. Open it for writing, and exit in case of error. Start a loop that runs until we receive **"q"** from the keyboard. Read a character (**key**) and write it to the file. If **key** is Enter, use **fflush()**. Close and delete the file.

```c
#include<stdio.h>
#include<stdlib.h>
#include<unistd.h>
#include<sys/types.h>
#include<sys/stat.h>

#define FIFO_FILE "./pipe-chat-fifo"

int main(int argc, char ** argv)
{
  mkfifo(FIFO_FILE, 0600);
  FILE* f = fopen(FIFO_FILE, "w");
  if(f == NULL)
  {
    printf("Error open file!\n");
    return EXIT_FAILURE;
  }

  char key;
  do
  {
    key = getchar();
    fputc(key, f);
    if(key == 10) fflush(f);
  }
  while(key != 'q');

  fclose(f);
  unlink(FIFO_FILE);
  return EXIT_SUCCESS;
}
```

Compile and run the program:
```
gcc pipe-chat-server.c -o pipe-chat-server
./pipe-chat-server
```

### pipe-chat-client.c

Open the file **./pipe-chat-fifo** for reading. Start a loop that runs until we receive the character **"q"**. Read a character (**key**) from the file. Print the received character to the console. Close and delete the file.

```c
#include<stdlib.h>
#include<stdio.h>
#include<unistd.h>

#define FIFO_FILE "./pipe-chat-fifo"

int main(int argc, char ** argv)
{
  FILE* f = fopen(FIFO_FILE, "r");
  if(f == NULL)
  {
    printf("Error open file!\n");
    return EXIT_FAILURE;
  }

  char key;
  do
  {
    key = fgetc(f);
    putchar(key);
  }
  while(key != 'q');

  fclose(f);
  unlink(FIFO_FILE);
  return EXIT_SUCCESS;
}
```

Compile and run the program:
```
gcc pipe-chat-client.c -o pipe-chat-client
./pipe-chat-client
```

### pipe-echo-chat.c
The presented program implements a chat application that returns an echo and demonstrates the use of named pipes.

Create a named pipe **pipe-echo-chat-fifo-file**. Create a child process (**fork**), and exit the program in case of error:
- **Parent process**: Open **pipe-echo-chat-fifo-file** for writing, and exit in case of error. Read from the keyboard and send what was read to the file. Close the file descriptor.
- **Child process**: Open **pipe-echo-chat-fifo-file** for reading, and exit in case of error. Read a message from the input file descriptor. Print the received message. Close the file descriptor.

```c
#include<stdio.h>
#include<string.h>
#include<sys/stat.h>
#include<sys/types.h>
#include<stdlib.h>
#include<unistd.h>
#include<fcntl.h>

#define FIFO_FILE "pipe-echo-chat-fifo-file"

int main(int argc, char ** argv)
{
   mkfifo(FIFO_FILE, 0644);

   int pid = fork();
   if(pid == -1)
   {
      printf("Error fork!\n");
      return EXIT_FAILURE;
   }

   if(pid > 0)
   {
      int fd = open(FIFO_FILE, O_WRONLY);
      if(fd == -1)
      {
         printf("Error open file for writing!\n");
         return EXIT_FAILURE;
      }

      char writeBuffer[80];
      while (1)
      {
             fgets(writeBuffer, 80, stdin);
             write(fd, writeBuffer, strlen(writeBuffer) + 1);
      }
      close(fd);
   }
   else
   {
      int fd = open(FIFO_FILE, O_RDONLY);
      if(fd == -1)
      {
         printf("Error open file for reading!\n");
         return EXIT_FAILURE;
      }

      char readBuffer[80];
      while (1)
      {
         read(fd, readBuffer, sizeof(readBuffer));
         printf("%s\n", readBuffer);

      }
      close(fd);
   }

   unlink(FIFO_FILE);

   return EXIT_SUCCESS;
}
```

Compile and run the program:
```
gcc pipe-echo-chat.c -o pipe-echo-chat
./pipe-echo-chat
```