; x86汇编程序 - 使用多个寄存器计算多个数的和
section .data
    num1 dd 10          ; 定义第一个数
    num2 dd 20          ; 定义第二个数
    num3 dd 30          ; 定义第三个数
    num4 dd 40          ; 定义第四个数
    result dd 0         ; 存储结果

section .text
    global _start

_start:
    ; 将四个数加载到不同的寄存器中
    mov eax, [num1]     ; 将num1的值加载到EAX寄存器
    mov ebx, [num2]     ; 将num2的值加载到EBX寄存器
    mov ecx, [num3]     ; 将num3的值加载到ECX寄存器
    mov edx, [num4]     ; 将num4的值加载到EDX寄存器
    
    ; 计算总和
    add eax, ebx        ; EAX = EAX + EBX (10 + 20 = 30)
    add eax, ecx        ; EAX = EAX + ECX (30 + 30 = 60)
    add eax, edx        ; EAX = EAX + EDX (60 + 40 = 100)
    
    ; 将结果保存到内存
    mov [result], eax   ; 将最终结果保存到result变量
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    xor ebx, ebx        ; 退出状态码
    int 0x80            ; 调用系统中断