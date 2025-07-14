#include "memory.h"
#include <stdlib.h>

void *reallocate(void *pointer, size_t oldSize, size_t newSize) {
  (void)oldSize; // TODO: oldSize is not used in this implementation
  if (newSize == 0) {
    free(pointer);
    return NULL;
  }
  void *result = realloc(pointer, newSize);
  if (result == NULL) {
    // Handle memory allocation failure
    exit(1);
  }
  return result;
}
