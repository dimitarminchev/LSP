## Creating Threads

Initially, the **main()** function of your program runs in a single, default thread. All other threads must be explicitly created by the programmer. The **pthread_create()** function creates a new thread and makes it executable. This function can be called any number of times from anywhere within your code.

Arguments of **pthread_create()**:

- **thread**: a unique identifier for the new thread, returned by the function.
- **attr**: an attribute object that may be used to set thread attributes. You can specify a thread attributes object, or NULL for the default values.
- **start_routine**: the routine that the thread will execute once it is created.
- **arg**: a single argument that may be passed to **start_routine**. It must be passed by reference, as a pointer of type void. NULL may be used if no argument is to be passed.