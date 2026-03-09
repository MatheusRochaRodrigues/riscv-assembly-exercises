# Exercise — Memory-Mapped I/O Polling
# This program demonstrates how to interact with memory-mapped input and output devices using RISC-V assembly.
# It waits for an input device to be ready, reads a byte, and writes it to an output device.
# Input device -> program reads data -> sends it to output device

lui x1, 0xB0000001
addi x1, x1, 1
lui x2, 0xB0000000
lb x4, 0(x2)
andi x5, x4, 64
beq x5, x0, -8
sb 0, 0(x2) 
lb x6, 0(x1)
lui x7, 0xc0000000
sb x6, 0(x7)
jal x0, -28

