# Makefile for compilation and cleanup

# Compiler settings
CC = gcc
CFLAGS = -Wall -Wextra -std=c99
LDFLAGS = 

# Target executable name
TARGET = program

# Source files
SOURCES = main.c
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compilation rule
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

# Object file compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target - removes object files and executable
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all - removes object files, executable, and any backup files
clean-all: clean
	rm -f *~ *.bak *.tmp

# Install target (example)
install: $(TARGET)
	@echo "Installing $(TARGET) to /usr/local/bin..."
	@cp $(TARGET) /usr/local/bin/
	@echo "Installation complete."

# Help target
help:
	@echo "Available targets:"
	@echo "  all        - Build the program (default)"
	@echo "  clean      - Remove object files and executable"
	@echo "  clean-all  - Remove all build artifacts and backup files"
	@echo "  install    - Install the executable to system directory"
	@echo "  help       - Show this help message"

.PHONY: all clean clean-all install help