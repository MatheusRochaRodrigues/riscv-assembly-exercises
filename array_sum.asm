# array_sum.asm
# Computes the sum of an integer array
# Array hardcoded in .data, result returned in a0

    .data
array:  .word 1, 2, 3, 4, 5
length: .word 5

    .text
    .global _start

_start:
    la t0, array      # t0 = pointer to array
    lw t1, length     # t1 = array length
    li a0, 0          # sum = 0
sum_loop:
    beq t1, zero, sum_done
    lw t2, 0(t0)
    add a0, a0, t2
    addi t0, t0, 4
    addi t1, t1, -1
    j sum_loop

sum_done:
    li a7, 93         # exit
    ecall