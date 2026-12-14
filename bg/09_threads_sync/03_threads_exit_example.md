## Пример за изход от нишка

Дефинираме функция за почистване, която освобождава заетата памет. Дефинираме функцията на нишката: забраняваме прекратяването на нишката; заемаме 1K памет и извеждаме съобщение; добавяме обработчик за почистване при изход от нишката, като му предаваме заетата памет като параметър; разрешаваме прекратяването на нишката; отпечатваме 5 съобщения за 5 секунди; изваждаме и изпълняваме обработчика за почистване.

### thread-clean-exit.c

```c
#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include <unistd.h>
#define MEM_SIZE 1024 // 1K
// Thread Cleanup Handler Function
void thread_cleanup_handler(void *arg)
{
  free(arg);
  printf("Freed %i bytes allocated memory.\n", MEM_SIZE);
}
// Thread Handler Function
void *thread_handler(void * arg)
{
  // Critical Section
  pthread_setcancelstate(PTHREAD_CANCEL_DISABLE, NULL);

  void *mem = malloc(MEM_SIZE);
  printf("Allocated %i bytes memory.\n", MEM_SIZE);

  // Attach Thread Cleanup Handler
  pthread_cleanup_push(thread_cleanup_handler, mem);

  // End of Critical Section
  pthread_setcancelstate(PTHREAD_CANCEL_ENABLE, NULL);

  for(int i=0; i<5; i++)
  {
    sleep(1); // sleep for 1 second
    printf("Important process %i is running...\n", i+1);
  }

  // Execute Thread Cleanup Handler
  pthread_cleanup_pop(1);
  return NULL;
}
// Main Function
int main(int argc, char *argv[])
{
  pthread_t thread;
  int result = pthread_create(&thread, NULL, thread_handler, NULL);
  if(result != 0)
  {
    printf("Error creating thread!\n");
    return EXIT_FAILURE; // -1
  }
  pthread_join(thread, NULL);
  return EXIT_SUCCESS; // 0
}
```

Компилирайте и стартирайте програмата, като изрично укажете на компилатора да използва библиотеката за нишки:
```
gcc thread-clean-exit.c -o thread-clean-exit -lpthread
./thread-clean-exit
```