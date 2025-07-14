#include <stdio.h>

#include "compiler.h"
#include "scanner.h"

void compile(const char *source) {
  initScanner(source);

  int line = -1;

  for (;;) {
    // ok, we have a scanner and an infinite loop, let's start scanning
    // we are going to have a method scan that gives us a token. Then we'll
    // compile the token and likely make it execute in our vm?
    Token token = scanToken();
    if (token.line != line) {
      printf("%4d ", token.line);
      line = token.line;
    } else {
      printf("    | ");
    }

    printf("%2d '%.*s'\n", token.type, token.length, token.start);

    if (token.type == TOKEN_EOF) {
      break;
    }
  }
}
