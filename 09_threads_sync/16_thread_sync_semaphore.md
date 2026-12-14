## Example of Synchronization Using a Semaphore

We declare a semaphore (_Variable: sem_). We declare a balance (_Variable: balance_) and initialize it with 1000. We define a thread function that acquires the semaphore, processes the argument and releases the semaphore. We initialize the semaphore with the value 1 (_meaning: free_). We start the first thread and pass it the deposit amount (_Variable: deposit_amount_). We start the second thread and pass it the deposit amount (_Variable: deposit_amount_). We wait for both threads to finish their work and destroy the semaphore.

### thread-sync-semaphore.c
```c
#include<stdio.h>
#include<stdlib.h>
#include<pthread.h>
#include<semaphore.h>

// Global Semaphore
sem_t sem;

// Global Variable Balance
int balance = 1000;

// Thread Handler Function to Deposit Money into the Balance
void *deposit(void *arg)
{
  // Critical Section
  sem_wait(&sem);

  int deposit_amount = *(int *)arg;
  balance += deposit_amount;
  printf("Balance: $%i\n", balance);

  sem_post(&sem);
  // End of Critical Section
  return NULL;
}

// Main Function
int main(int argc, char *argv[])
{
  int result;
  pthread_t thread1, thread2;
  int deposit_amount = 200;

  // Semaphore Initialization
  sem_init(&sem, 0, 1);

  // Create Thread
  result = pthread_create(&thread1, NULL, &deposit, &deposit_amount);
  if(result != 0)
  {
    printf("Error creating thread one.\n");
    return EXIT_FAILURE; // -1
  }
  result = pthread_create(&thread2, NULL, &deposit, &deposit_amount);
  if(result != 0)
  {
    printf("Error creating thread two.\n");
    return EXIT_FAILURE; // -1
  }

  // Execute and join the results
  pthread_join(thread1, NULL);
  pthread_join(thread2, NULL);

  // Semaphore Destroy
  sem_destroy(&sem);

  return EXIT_SUCCESS; // 0
}
```

Compile and run the program, explicitly instructing the compiler to use the threads library:
```
gcc thread-sync-semaphore.c -o thread-sync-semaphore -lpthread
./thread-sync-semaphore
```