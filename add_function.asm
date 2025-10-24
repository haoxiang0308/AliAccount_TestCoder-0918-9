section .text
    global add_numbers

; Function: add_numbers
; Parameters: two integers passed in EAX and EBX registers
; Returns: sum of the two integers in EAX register
add_numbers:
    add eax, ebx    ; Add the values in EAX and EBX, result stored in EAX
    ret             ; Return to caller