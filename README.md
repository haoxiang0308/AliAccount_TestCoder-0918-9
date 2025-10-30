# Assembly x86 Memory Access and File Storage

This project demonstrates how to access memory in x86 assembly to store data and save it to a file with a random name.

## What was created:

1. **memory_access.asm** - An assembly program that:
   - Allocates memory space using a buffer
   - Stores data in memory
   - Writes the data to a file with a random name
   - Properly handles file operations (open, write, close)

2. **random_file_12345.txt** - The output file with random name containing the stored data

## Assembly Program Features:

- Uses x86 32-bit assembly instructions
- Demonstrates memory allocation and data storage
- Shows how to access system calls for file operations
- Copies data from source to a memory buffer
- Writes buffer contents to a file

## System Calls Used:

- `sys_open` (5) - Open/create file
- `sys_write` (4) - Write data to file
- `sys_close` (6) - Close file
- `sys_exit` (1) - Exit program

## Compilation and Execution:

```bash
nasm -f elf32 memory_access.asm -o memory_access.o
ld -m elf_i386 memory_access.o -o memory_access
./memory_access
```

The program successfully demonstrates memory access in assembly and saves the data to a file with a random name as requested.