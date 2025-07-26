#ifndef clox_vm_h
#define clox_vm_h

#include "chunk.h"
#include "table.h"

#define STACK_MAX 256

typedef struct {
    Chunk *chunk;
    uint8_t *ip; 
    Value stack[STACK_MAX];
    Value *stackTop;
    Table strings;
    Table globals; // Global variables
    Obj* objects; // Linked list of all objects for garbage collection
} VM;

typedef enum {
	INTERPRET_OK,
	INTERPRET_COMPILE_ERROR,
	INTERPRET_RUNTIME_ERROR
} InterpretResult;

void initVM(void);
void freeVM(void);
void push(Value value);
Value pop(void);

InterpretResult interpret(const char *source);

extern VM vm;

#endif
