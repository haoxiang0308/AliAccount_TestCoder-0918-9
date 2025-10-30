section .data
    ; Mensagem para escrever no arquivo
    msg db 'Dados armazenados na memoria e escritos no arquivo!', 10
    msg_len equ $ - msg
    
    ; Buffer para armazenar o nome do arquivo
    filename db 'random_file_12345.txt', 0  ; Nome aleatório de exemplo
    
    ; Buffer para armazenar dados na memória
    buffer db 256 dup(0)  ; 256 bytes de buffer na memória

section .bss
    file_descriptor resb 4
    bytes_written resb 4

section .text
    global _start

_start:
    ; Copiar mensagem para o buffer na memória
    mov esi, msg        ; Fonte: mensagem
    mov edi, buffer     ; Destino: buffer na memória
    mov ecx, msg_len    ; Contador: tamanho da mensagem
    cld                 ; Direção: incrementar
    rep movsb           ; Copiar bytes da mensagem para o buffer
    
    ; Abrir arquivo para escrita (criar ou truncar)
    mov eax, 5          ; sys_open
    mov ebx, filename   ; nome do arquivo
    mov ecx, 577        ; O_CREAT | O_WRONLY | O_TRUNC (64|1|512)
    mov edx, 0644q      ; permissões do arquivo
    int 0x80            ; chamar sistema
    
    ; Armazenar o descritor de arquivo
    mov [file_descriptor], eax
    
    ; Escrever dados do buffer na memória para o arquivo
    mov eax, 4          ; sys_write
    mov ebx, [file_descriptor]  ; descritor de arquivo
    mov ecx, buffer     ; buffer contendo os dados
    mov edx, msg_len    ; número de bytes a escrever
    int 0x80            ; chamar sistema
    
    ; Armazenar número de bytes escritos
    mov [bytes_written], eax
    
    ; Fechar arquivo
    mov eax, 6          ; sys_close
    mov ebx, [file_descriptor]  ; descritor de arquivo
    int 0x80            ; chamar sistema
    
    ; Sair do programa
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; código de saída
    int 0x80            ; chamar sistema