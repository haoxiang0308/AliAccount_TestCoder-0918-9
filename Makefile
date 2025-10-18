# Makefile for compilation and cleaning

# Compiler settings
CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compilation target
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Object compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all (including dependencies)
clean-all: clean
	rm -f *.d

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Compile the program (default)"
	@echo "  clean     - Remove object files and executable"
	@echo "  clean-all - Remove all generated files"
	@echo "  help      - Show this help message"

.PHONY: all clean clean-all help