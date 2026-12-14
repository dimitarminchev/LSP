## Creating Static and Dynamic Libraries

Combine the object files into a single static library (archive) using the command:

```
ar rcs bin/static/libadd.a bin/static/add.o bin/static/answer.o
```

Link **main.o** statically with the library using the command:

```
gcc bin/main.o -Lbin/static -ladd -o bin/statically-linked
```

To create a shared library whose name ends with **.so** instead of **.a**, use the command:

```
gcc -shared bin/shared/add.o bin/shared/answer.o -o bin/shared/libadd.so
```

Link **main.o** dynamically with the shared library using the command:

```
gcc bin/main.o -Lbin/shared -ladd -o bin/use-shared-library
```

### Run as Superuser
Move the shared library to the default location:
```
sudo mv bin/shared/libadd.so /usr/lib
sudo chmod u=rwx,go=rx /usr/lib/libadd.so
```

Use the shared library through **LD_LIBRARY_PATH**:
```
LD_LIBRARY_PATH=$(pwd)/bin/shared bin/use-shared-library
```
