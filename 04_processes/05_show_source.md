## Display File Source Code

Initialize the variables. Execute **nano show-source.c**. If execution is unsuccessful, print a message and exit.

### show-source.c
```c
#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
int main(int argc, char * argv[])
{
   int ret = execl("/bin/nano", "nano", "show-source.c", NULL);
   if (ret == -1)
   {
     printf("Error running nano!\n");
     return EXIT_FAILURE; // -1
   }
   return EXIT_SUCCESS; // 0
}
```

Compile and run the program:
```
gcc show-source.c -o show-source
./show-source
```