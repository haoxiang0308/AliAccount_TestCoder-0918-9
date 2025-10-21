; x86汇编程序：使用寄存器计算和并保存结果
section .data
    result_msg db 'The sum is: ', 0
    newline db 10, 0

section .bss
    sum resb 4          ; 为结果预留空间

section .text
    global _start

_start:
    ; 使用寄存器进行求和计算
    mov eax, 10         ; 将第一个数(10)加载到EAX寄存器
    mov ebx, 20         ; 将第二个数(20)加载到EBX寄存器
    mov ecx, 30         ; 将第三个数(30)加载到ECX寄存器
    mov edx, 40         ; 将第四个数(40)加载到EDX寄存器

    ; 执行求和运算
    add eax, ebx        ; EAX = EAX + EBX = 10 + 20 = 30
    add eax, ecx        ; EAX = EAX + ECX = 30 + 30 = 60
    add eax, edx        ; EAX = EAX + EDX = 60 + 40 = 100

    ; 将结果保存到内存
    mov [sum], eax      ; 将EAX寄存器的值保存到sum变量

    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态码
    int 0x80            ; 调用内核