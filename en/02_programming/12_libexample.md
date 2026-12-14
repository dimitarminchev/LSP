## Testing the Library
In the `libexample/` folder, create a file `test.c` using the command:
```
nano test.c
```

### test.c
```c
#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
int main()
{
        // Load the dynamic library:
        void* lib_add = dlopen("bin/shared/libadd.so",  RTLD_LAZY | RTLD_GLOBAL);

        // Declare the function pointers:
        void (*fptr_setSummand)(int);
        int  (*fptr_add)(int);

        // Get the pointers to the functions within the library:
        fptr_setSummand = dlsym(lib_add, "setSummand");
        fptr_add = dlsym(lib_add, "add");

        // Call the function via the function pointer:
        fptr_setSummand(42);
        int result = fptr_add(7);
        printf("Result: %d\n", result);

        return 0;
}
```

Compile the test program using the command:
```
gcc test.c -ldl -o test
```

Run the test program using the command:
```
./test
```

As a result, if executed successfully, you should see the following three lines:
```
Library is initialized
Result: 49
Library is exited
```
