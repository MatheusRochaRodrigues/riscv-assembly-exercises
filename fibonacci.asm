# fibonacci.asm
# Calculates first N Fibonacci numbers and stores last in a0
# Usage: set a0 to N, result in a0

    .text
    .global _start

_start:
    li a0, 10         # compute first 10 Fibonacci numbers
    jal fibonacci
    li a7, 93         # exit
    ecall

fibonacci:
    li t0, 0          # f0
    li t1, 1          # f1
    li t2, 2          # counter

    beq a0, 0, fib_done
    beq a0, 1, fib_done

fib_loop:
    add t3, t0, t1    # f_next = f0 + f1
    mv t0, t1
    mv t1, t3
    addi t2, t2, 1
    blt t2, a0, fib_loop

fib_done:
    mv a0, t1         # last Fibonacci number
    ret