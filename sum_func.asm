section .text
    global add_numbers

; Function: add_numbers
; Parameters: two integers passed in EAX and EBX registers
; Returns: sum in EAX register
add_numbers:
    add eax, ebx    ; Add the values in EAX and EBX, result in EAX
    ret             ; Return to caller