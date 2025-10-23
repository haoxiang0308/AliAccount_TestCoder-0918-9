# Простой Makefile для компиляции программы на C
CC = gcc
CFLAGS = -Wall -Wextra -std=c99
TARGET = program
SOURCE = program.c

$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

clean:
	rm -f $(TARGET)

.PHONY: clean