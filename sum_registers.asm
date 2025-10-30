; x86汇编程序 - 使用寄存器计算和
section .data
    ; 数据段（可选）
    result_msg db 'Sum result: ', 0
    newline db 10, 0

section .bss
    ; 未初始化数据段
    sum resb 4    ; 用于存储结果

section .text
    global _start

_start:
    ; 将两个值加载到寄存器中
    mov eax, 25   ; 将25加载到EAX寄存器
    mov ebx, 17   ; 将17加载到EBX寄存器
    
    ; 计算和并存储到EAX中
    add eax, ebx  ; EAX = EAX + EBX
    
    ; 将结果存储到内存
    mov [sum], eax
    
    ; 退出程序
    mov eax, 1    ; 系统调用号 (sys_exit)
    mov ebx, 0    ; 退出状态
    int 0x80      ; 调用内核