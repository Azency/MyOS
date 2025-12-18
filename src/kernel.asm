; src/kernel.asm
[org 0x1000]    ; 【关键】告诉编译器，这段代码会被加载到内存地址 0x1000 处

kernel_start:
    ; 打印一句话，证明我们成功跳到了这里
    mov si, kernel_msg
    call print_string

    jmp $       ; 死循环，内核任务结束

; --- 简单的打印函数 (复用之前的逻辑) ---
print_string:
    mov ah, 0x0e
.loop:
    lodsb
    cmp al, 0
    je .done
    int 0x10
    jmp .loop
.done:
    ret

kernel_msg: db 'Success! Landed in Kernel Space!', 0