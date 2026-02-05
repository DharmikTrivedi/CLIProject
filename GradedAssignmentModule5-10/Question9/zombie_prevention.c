#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main() {
    int num_children = 5;
    pid_t pid;

    printf("Parent PID: %d\n", getpid());

    // Create multiple child processes
    for (int i = 0; i < num_children; i++) {
        pid = fork();

        if (pid < 0) {
            perror("fork failed");
            exit(1);
        }

        if (pid == 0) {
            // Child process
            printf("Child %d started with PID %d\n", i + 1, getpid());
            sleep(1);  // simulate some work
            printf("Child %d exiting (PID %d)\n", i + 1, getpid());
            exit(0);
        }
    }

    // Parent process: clean up children
    int status;
    pid_t child_pid;

    while ((child_pid = waitpid(-1, &status, 0)) > 0) {
        printf("Parent cleaned up child PID: %d\n", child_pid);
    }

    printf("All children cleaned up. No zombies.\n");
    return 0;
}
