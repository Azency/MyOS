# 使用 Ubuntu 22.04 (ARM64 版本，完美适配 M3 芯片，速度极快)
FROM ubuntu:22.04

# 避免安装过程中的交互提示
ENV DEBIAN_FRONTEND=noninteractive


# 安装核心开发工具
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    wget \
    curl \
    vim \
    gdb-multiarch \
    qemu-system-misc \
    # --- x86 OS 开发工具链 ---
    # 你的 M3 是 ARM 架构，开发 x86 OS 需要这些“交叉编译器”
    gcc-x86-64-linux-gnu \
    binutils-x86-64-linux-gnu \
    nasm \
    # --- RISC-V OS 开发工具链 ---
    gcc-riscv64-unknown-elf \
    binutils-riscv64-unknown-elf \
    && rm -rf /var/lib/apt/lists/*

# 设置工作目录
WORKDIR /workspaces