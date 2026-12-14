## Функции за управление на нишки

```c
int pthread_create(pthread_t *thread, const pthread_attr_t *attr, void *(*start_routine) (void *), void *arg);
```
Стартира нова нишка в извикващия процес.

```c
int pthread_join(pthread_t thread, void **retval);
```
Изчаква приключването на определена нишка.

```c
void pthread_exit(void *retval);
```
Прекратява извикващата нишка и връща стойност чрез **retval**, която (ако нишката може да бъде съединена) е достъпна за друга нишка в същия процес, която извиква **pthread_join()**.
