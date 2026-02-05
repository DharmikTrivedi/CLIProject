#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/wait.h>

volatile sig_atomic_t got_sigterm = 0;
volatile sig_atomic_t got_sigint = 0;

void handle_sigterm(int sig) {
    printf("Parent received SIGTERM (signal %d) from child 1\n", sig);
    got_sigterm = 1;
}

void handle_sigint(int sig) {
    printf("Parent received SIGINT (signal %d) from child 2\n", sig);
    got_sigint = 1;
}

int main() {
    pid_t child1, child2;

    // Register signal handlers
    signal(SIGTERM, handle_sigterm);
    signal(SIGINT, handle_sigint);

    printf("Parent PID: %d\n", getpid());

    // Create first child
    child1 = fork();
    if (child1 == 0) {
        sleep(5);
        printf("Child 1 sending SIGTERM to parent\n");
        kill(getppid(), SIGTERM);
        exit(0);
    }

    // Create second child
    child2 = fork();
    if (child2 == 0) {
        sleep(10);
        printf("Child 2 sending SIGINT to parent\n");
        kill(getppid(), SIGINT);
        exit(0);
    }

    // Parent runs indefinitely until both signals received
    while (1) {
        if (got_sigterm && got_sigint) {
            printf("Parent received both signals. Exiting gracefully...\n");
            break;
        }
        sleep(1);
    }

    // Wait for children to finish
    wait(NULL);
    wait(NULL);

    return 0;
}
