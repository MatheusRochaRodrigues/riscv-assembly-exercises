# factorial.asm
# Computes the factorial of an integer in a0 and prints result (stdout)
# Usage: set a0 to the number, result printed to stdout

    .data
result: .word 0

    .text
    .global _start

_start:
    li a0, 5          # number to compute factorial (5)
    jal factorial
    # print result (optional, using ecall)
    li a7, 93         # exit
    ecall

factorial:
    mv t0, a0         # t0 = n
    li t1, 1          # t1 = result

fact_loop:
    beq t0, zero, fact_done
    mul t1, t1, t0
    addi t0, t0, -1
    j fact_loop

fact_done:
    mv a0, t1
    ret