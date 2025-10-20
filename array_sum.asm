; x86汇编程序 - 使用寄存器计算数组元素的和
section .data
    array dd 5, 10, 15, 20, 25    ; 定义一个包含5个元素的数组
    array_size equ 5               ; 数组大小
    result dd 0                    ; 存储结果

section .text
    global _start

_start:
    ; 初始化寄存器
    mov ecx, array_size    ; ECX作为计数器
    mov esi, 0             ; ESI作为数组索引
    mov eax, 0             ; EAX存储累加和
    
sum_loop:
    ; 检查是否已处理完所有元素
    cmp ecx, 0
    je end_sum
    
    ; 计算当前元素的地址并加载值
    mov ebx, [array + esi*4]  ; 将array[esi]的值加载到EBX
    add eax, ebx              ; 将当前元素加到累加和中
    
    ; 更新索引和计数器
    inc esi                   ; 索引递增
    dec ecx                   ; 计数器递减
    
    jmp sum_loop              ; 跳转到循环开始处

end_sum:
    ; 将最终结果保存到内存
    mov [result], eax         ; 将结果保存到result变量
    
    ; 程序退出
    mov eax, 1                ; sys_exit系统调用号
    xor ebx, ebx              ; 退出状态码
    int 0x80                  ; 调用系统中断