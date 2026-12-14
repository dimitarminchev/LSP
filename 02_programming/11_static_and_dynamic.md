## Създаване на статична и динамична библиотека

Комбинирайте обектните файлове в една статична библиотека (архив), посредством командата:

```
ar rcs bin/static/libadd.a bin/static/add.o bin/static/answer.o
```

Свържете статично **main.o** с библиотеката, посредством командата:

```
gcc bin/main.o -Lbin/static -ladd -o bin/statically-linked
```

За да създадете споделена библиотека, чието име завършва на **.so** вместо на **.a**, използвайте командата:

```
gcc -shared bin/shared/add.o bin/shared/answer.o -o bin/shared/libadd.so
```

Свържете динамично **main.o** със споделената библиотека, посредством командата:

```
gcc bin/main.o -Lbin/shared -ladd -o bin/use-shared-library
```

### Изпълнете като суперпотребител
Преместете споделената библиотека в местоположението по подразбиране:
```
sudo mv bin/shared/libadd.so /usr/lib
sudo chmod u=rwx,go=rx /usr/lib/libadd.so
```

Използвайте споделената библиотека посредством **LD_LIBRARY_PATH**:
```
LD_LIBRARY_PATH=$(pwd)/bin/shared bin/use-shared-library
```
