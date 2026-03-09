# bubble_sort.asm
# Sorts a hardcoded array using bubble sort
# Result left in the array in memory

    .data
array:  .word 5, 3, 4, 1, 2
length: .word 5

    .text
    .global _start

_start:
    lw t3, length
    addi t3, t3, -1       # outer loop limit
outer_loop:
    beq t3, zero, sort_done
    li t0, 0
inner_loop:
    lw t1, array(t0)
    lw t2, array+4(t0)
    blt t1, t2, no_swap
    # swap
    sw t2, array(t0)
    sw t1, array+4(t0)
no_swap:
    addi t0, t0, 4
    addi t0, t0, 4
    blt t0, t3, inner_loop
    addi t3, t3, -1
    j outer_loop

sort_done:
    li a7, 93
    ecall