## Функции за прекратяване на нишки

```c
int pthread_cancel(pthread_t thread);
```
Изпраща заявка за прекратяване на нишката **thread**.

```c
int pthread_setcancelstate(int state, int *oldstate);
```
Задава състоянието за прекратяване на нишката чрез **state**: **PTHREAD_CANCEL_ENABLE** или **PTHREAD_CANCEL_DISABLE**.

```c
int pthread_setcanceltype(int type, int *oldtype);
```
Задава типа на прекратяване на нишката чрез **type**: **PTHREAD_CANCEL_DEFERRED** или **PTHREAD_CANCEL_ASYNCHRONOUS**.