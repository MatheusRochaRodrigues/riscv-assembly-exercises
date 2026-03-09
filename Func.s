# This activity demonstrates how to implement and call a function in RISC-V assembly
.global _start

soma:
    add a0, a0, a1
    ret

_start:
    li a0, 7
    li a1, 2
    jal soma


end:
    li a0, 0
    li a7, 93
    ecall
