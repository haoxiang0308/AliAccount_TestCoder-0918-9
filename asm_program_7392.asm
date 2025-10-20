section .data
    hello db 'Hello', 10    ; Message string with newline
    hello_len equ $ - hello ; Length of the message

section .text
    global _start

_start:
    ; Write system call
    mov eax, 4          ; sys_write
    mov ebx, 1          ; file descriptor (stdout)
    mov ecx, hello      ; message to write
    mov edx, hello_len  ; number of bytes to write
    int 0x80            ; call kernel

    ; Exit system call
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; exit status
    int 0x80            ; call kernel