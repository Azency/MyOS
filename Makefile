ASM = nasm
QEMU = qemu-system-x86_64

# 源文件
SRC_BOOT = src/boot.asm
SRC_KERNEL = src/kernel.asm

# 中间产物
BIN_BOOT = boot.bin
BIN_KERNEL = kernel.bin

# 最终镜像
OS_IMAGE = os-image.bin

# 默认目标
all: $(OS_IMAGE)

# 1. 编译引导扇区
$(BIN_BOOT): $(SRC_BOOT)
	$(ASM) -f bin $(SRC_BOOT) -o $(BIN_BOOT)

# 2. 编译内核
$(BIN_KERNEL): $(SRC_KERNEL)
	$(ASM) -f bin $(SRC_KERNEL) -o $(BIN_KERNEL)

# 3. 【关键】拼接文件
# 使用 cat 命令将 boot.bin 和 kernel.bin 合并
$(OS_IMAGE): $(BIN_BOOT) $(BIN_KERNEL)
	cat $(BIN_BOOT) $(BIN_KERNEL) > $(OS_IMAGE)
	@echo "构建完成！生成了 $(OS_IMAGE)"

# 4. 运行
run: $(OS_IMAGE)
	@echo "请在 Mac 终端执行："
	@echo "$(QEMU) -drive file=$(OS_IMAGE),format=raw"

clean:
	rm -f *.bin