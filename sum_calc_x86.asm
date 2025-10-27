; x86汇编程序：使用寄存器计算和
section .data
    num1 dd 15          ; 第一个数
    num2 dd 25          ; 第二个数
    num3 dd 35          ; 第三个数
    num4 dd 45          ; 第四个数
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将数字加载到寄存器中并计算和
    mov eax, [num1]     ; 将num1的值加载到eax
    add eax, [num2]     ; 将num2的值加到eax
    add eax, [num3]     ; 将num3的值加到eax
    add eax, [num4]     ; 将num4的值加到eax
    ; 此时eax包含四个数的和（120）
    
    ; 将结果保存到内存
    mov [result], eax   ; 将eax中的和保存到result变量
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用系统中断