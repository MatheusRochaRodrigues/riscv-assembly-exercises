# matrix_multiplication.asm
# Multiplies two 2x2 matrices and stores result in matrix C
# Matrices hardcoded in .data

    .data
A: .word 1, 2, 3, 4
B: .word 5, 6, 7, 8
C: .word 0, 0, 0, 0

    .text
    .global _start

_start:
    # C[0,0] = A[0,0]*B[0,0] + A[0,1]*B[1,0]
    lw t0, A
    lw t1, B
    lw t2, A+4
    lw t3, B+8
    mul t4, t0, t1
    mul t5, t2, t3
    add t6, t4, t5
    sw t6, C

    # C[0,1] = A[0,0]*B[0,1] + A[0,1]*B[1,1]
    lw t0, A
    lw t1, B+4
    lw t2, A+4
    lw t3, B+12
    mul t4, t0, t1
    mul t5, t2, t3
    add t6, t4, t5
    sw t6, C+4

    # C[1,0] = A[1,0]*B[0,0] + A[1,1]*B[1,0]
    lw t0, A+8
    lw t1, B
    lw t2, A+12
    lw t3, B+8
    mul t4, t0, t1
    mul t5, t2, t3
    add t6, t4, t5
    sw t6, C+8

    # C[1,1] = A[1,0]*B[0,1] + A[1,1]*B[1,1]
    lw t0, A+8
    lw t1, B+4
    lw t2, A+12
    lw t3, B+12
    mul t4, t0, t1
    mul t5, t2, t3
    add t6, t4, t5
    sw t6, C+12

    li a7, 93
    ecall