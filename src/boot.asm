; src/boot.asm
[org 0x7c00]

; --- 这里的 BOOT_DRIVE 变量用于保存 BIOS 告诉我们的驱动器号 ---
KERNEL_OFFSET equ 0x1000 ; 我们决定把内核加载到内存 0x1000 这个位置

start:
    ; 1. 初始化段寄存器
    xor ax, ax
    mov ds, ax
    mov es, ax

    ; 2. 初始化栈 (Stack) - 这一步很重要，调用函数需要栈
    mov bp, 0x9000  ; 把栈底设在远处，防止覆盖代码
    mov sp, bp

    ; 3. 保存驱动器号
    ; BIOS 启动时，会将当前启动盘的盘号存在 dl 寄存器中
    mov [BOOT_DRIVE], dl

    ; 4. 打印提示
    mov si, msg_load
    call print

    ; 5. 加载内核！
    call load_kernel

    ; 6. 跳转到内核执行
    ; 我们已经把代码读到了 KERNEL_OFFSET (0x1000)，现在跳过去
    mov si, msg_done
    call print
    jmp KERNEL_OFFSET

    jmp $

; --- 磁盘读取函数 ---
load_kernel:
    push dx         ; 保存寄存器

    mov ah, 0x02    ; BIOS 中断号：0x02 = 读取扇区
    mov al, 1       ; 读取的扇区数量：读取 1 个扇区 (512字节)
    mov ch, 0       ; 柱面 (Cylinder) 0
    mov dh, 0       ; 磁头 (Head) 0
    mov cl, 2       ; 扇区 (Sector) 2 
                    ; *注意*：扇区是从 1 开始数的！1 是引导扇区，2 是我们的内核

    mov dl, [BOOT_DRIVE] ; 驱动器号

    ; 设置目标内存地址 ES:BX
    ; 我们想加载到 0x1000，所以 ES=0, BX=0x1000
    mov bx, KERNEL_OFFSET 

    int 0x13        ; 调用 BIOS 磁盘中断！

    jc disk_error   ; 如果 Carry Flag 被置位，说明出错，跳转报错
    
    pop dx
    ret

disk_error:
    mov si, msg_err
    call print
    jmp $

; --- 打印函数 ---
print:
    mov ah, 0x0e
.loop:
    lodsb
    cmp al, 0
    je .done
    int 0x10
    jmp .loop
.done:
    ret

; --- 数据区 ---
BOOT_DRIVE: db 0
msg_load:   db 'Loading Kernel...', 0x0d, 0x0a, 0
msg_err:    db 'Disk Read Error!', 0
msg_done:   db 'Jump to Kernel!', 0x0d, 0x0a, 0

times 510-($-$$) db 0
dw 0xaa55