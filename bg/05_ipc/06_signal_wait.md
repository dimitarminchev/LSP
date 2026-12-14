## Изчакване на сигнали

```c
#include<signal.h>
int sigwait(const sigset_t *set, int *sig);
```

Функцията **sigwait()** спира изпълнението на извикващата нишка, докато някой от сигналите в множеството **set** не стане чакащ. Функцията приема сигнала (премахва го от списъка с чакащи сигнали) и връща номера на сигнала в **sig**. При успех **sigwait()** връща 0, а при грешка връща положително число – номера на грешката.

### Пример за изчакване на сигнал

Инициализирайте множество от сигнали, което съдържа само **SIGINT**, и блокирайте сигналите от това множество. Отпечатайте идентификатора на процеса (**pid**). Изчакайте входящ сигнал **SIGINT** (**Ctrl+C**) и изведете подходящо съобщение. Ако възникне грешка, преустановете програмата.

### signal-wait.c
```c
#include <stdio.h>
#include <stdlib.h>
#include <signal.h>
#include <unistd.h>

int main(int argc, char ** argv)
{
   int sig;
   sigset_t newset;
   sigemptyset(&newset);
   sigaddset(&newset, SIGINT); // Ctrl + C
   sigprocmask(SIG_BLOCK, &newset, 0);

   printf("My pid is %i\n", getpid());
   printf("Waiting...\n");

   while(!sigwait(&newset, &sig))
   {
     printf("SIGINT received\n");
     return EXIT_SUCCESS; // 0
   }

   return EXIT_FAILURE; // -1
}
```

Компилирайте и стартирайте програмата:
```
gcc signal-wait.c -o signal-wait
./signal-wait
```