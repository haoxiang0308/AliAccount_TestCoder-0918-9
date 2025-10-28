# Makefile for compilation and cleanup

# Compiler
CC = gcc
# Compiler flags
CFLAGS = -Wall -g
# Target executable name
TARGET = program
# Source files
SOURCES = $(wildcard *.c)
# Object files
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean build files
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all including temporary files
distclean: clean
	rm -f *.o *.bak *~

# Run the program
run: $(TARGET)
	./$(TARGET)

# Help target
help:
	@echo "Available targets:"
	@echo "  all     - Build the program (default)"
	@echo "  clean   - Remove object files and executable"
	@echo "  distclean - Remove all build artifacts"
	@echo "  run     - Build and run the program"
	@echo "  help    - Show this help message"