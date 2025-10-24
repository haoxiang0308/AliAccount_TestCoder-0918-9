section .text
    global _start

; Function to add two numbers
; Takes two integers as input and returns their sum
; For demonstration, we'll use a simple function that adds values in registers
add_two_numbers:
    push ebp
    mov ebp, esp
    
    ; Load the two parameters from stack
    mov eax, [ebp+8]    ; First number
    mov ebx, [ebp+12]   ; Second number
    add eax, ebx        ; Add them together, result in eax
    
    pop ebp
    ret

; Example of a simple addition function for two numbers in registers
; Input: eax and ebx contain the two numbers to add
; Output: eax contains the sum
add_registers:
    add eax, ebx
    ret

_start:
    ; Example usage of the function
    ; Put two numbers in registers
    mov eax, 5
    mov ebx, 10
    call add_registers   ; Result will be in eax (should be 15)
    
    ; Exit program
    mov eax, 1          ; sys_exit
    int 0x80            ; Call kernel