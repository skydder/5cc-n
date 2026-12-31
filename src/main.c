#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
  if (argc != 2) {
    fprintf(stderr, "invalid argument\n");
    return 1;
  }

  char *program = argv[1];
  // if program is empty string, first_term is going to be 0.
  long first_term = strtol(program, &program, 10);

  printf(".intel_syntax noprefix\n");
  printf(".globl main\n");
  printf("main:\n");
  printf("  mov rax, %ld\n", first_term);

  while (*program) {
    if (*program == '+') {
      program++;
      printf("  add rax, %ld\n", strtol(program, &program, 10));
      continue;
    }

    if (*program == '-') {
      program++;
      printf("  sub rax, %ld\n", strtol(program, &program, 10));
      continue;
    }

    fprintf(stderr, "unexpected letter: '%c'\n", *program);
    return 1;
  }

  printf("  ret\n");
  return 0;
}
