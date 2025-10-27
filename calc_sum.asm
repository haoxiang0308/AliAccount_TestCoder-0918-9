; x86汇编程序：使用寄存器计算和
section .data
    num1 dd 10          ; 第一个数
    num2 dd 20          ; 第二个数
    num3 dd 30          ; 第三个数
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将数字加载到寄存器中
    mov eax, [num1]     ; 将num1的值加载到eax
    add eax, [num2]     ; 将num2的值加到eax
    add eax, [num3]     ; 将num3的值加到eax
    ; 此时eax包含三个数的和
    
    ; 将结果保存到内存
    mov [result], eax   ; 将eax中的和保存到result变量
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用系统中断