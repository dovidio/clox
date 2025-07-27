# Compiler flags. Note that -g is included for debugging.
# More strict compilation
# CC = clang -g -Wall -Wextra -Wpedantic -Werror 
CC = clang -g -Wall -Wextra 

# Directories
BUILD_DIR = build
BIN_DIR = bin

# Object files with build directory prefix
OBJS = $(BUILD_DIR)/main.o $(BUILD_DIR)/chunk.o $(BUILD_DIR)/memory.o $(BUILD_DIR)/debug.o $(BUILD_DIR)/value.o $(BUILD_DIR)/vm.o $(BUILD_DIR)/compiler.o $(BUILD_DIR)/scanner.o $(BUILD_DIR)/object.o $(BUILD_DIR)/table.o

# Target executable in bin directory
TARGET = $(BIN_DIR)/lox

# Default target
all: $(TARGET)

# Create directories if they don't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# Link object files to create executable
$(TARGET): $(OBJS) | $(BIN_DIR)
	$(CC) -o $@ $^ 

# Compile source files to object files in build directory
$(BUILD_DIR)/%.o: %.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# Dependencies (unchanged, but now targeting build directory)
$(BUILD_DIR)/main.o: main.c chunk.h
$(BUILD_DIR)/chunk.o: chunk.c chunk.h memory.h
$(BUILD_DIR)/memory.o: memory.c memory.h
$(BUILD_DIR)/debug.o: debug.c debug.h value.h
$(BUILD_DIR)/value.o: value.c value.h
$(BUILD_DIR)/vm.o: vm.c vm.h common.h debug.h
$(BUILD_DIR)/compiler.o: compiler.c compiler.h scanner.h 
$(BUILD_DIR)/scanner.o: scanner.c scanner.h common.h
$(BUILD_DIR)/object.o: object.c object.h value.h common.h
$(BUILD_DIR)/table.o: table.c table.h common.h

# Clean build artifacts
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

# Phony targets
.PHONY: all clean
