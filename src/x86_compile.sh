# 使用 nasm 编译器，生成二进制文件
# -f bin: 指定输出格式为纯二进制 (flat binary)
# src/boot.asm: 输入文件
# -o boot.bin: 输出文件
nasm -f bin src/boot.asm -o boot.bin