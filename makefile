# Compiler flags. Note that -g is included for debugging.
# More strict compilation
# CC = clang -g -Wall -Wextra -Wpedantic -Werror 
CC = clang -g -Wall -Wextra 

OBJS = main.o chunk.o memory.o debug.o value.o vm.o compiler.o scanner.o object.o table.o

TARGET = lox

$(TARGET): $(OBJS)
	$(CC) -o $@ $^ 


# Compile source files to object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

main.o: main.c chunk.h
chunk.o: chunk.c chunk.h memory.h
memory.o: memory.c memory.h
debug.o: debug.c debug.h value.h
value.o: value.c value.h
vm.o: vm.c vm.h common.h debug.h
compiler.o: compiler.c compiler.h scanner.h 
scanner.o: scanner.c scanner.h common.h
object.o: object.c object.h value.h common.h
table.o: table.c table.h common.h

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean
