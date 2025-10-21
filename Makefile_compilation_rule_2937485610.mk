# Makefile for compiling a C program

CC = gcc
CFLAGS = -Wall -g

# Target executable name
TARGET = hello

# Source file
SOURCE = hello.c

# Default rule
all: $(TARGET)

# Rule to compile the program
$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

# Clean rule to remove compiled files
clean:
	rm -f $(TARGET)

# Phony targets
.PHONY: all clean