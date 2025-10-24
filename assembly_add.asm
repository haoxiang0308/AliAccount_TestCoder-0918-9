section .text
    global add_func

; Function: add_func
; Parameters: two integers passed on the stack (first at [ebp+8], second at [ebp+12])
; Returns: sum in eax
add_func:
    push ebp        ; Save base pointer
    mov ebp, esp    ; Set up new base pointer
    
    mov eax, [ebp+8]    ; Load first parameter into eax
    add eax, [ebp+12]   ; Add second parameter to eax
    
    pop ebp         ; Restore base pointer
    ret             ; Return with result in eax