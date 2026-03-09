# Exercise — Stack Usage and Function Interaction in RISC-V
# This activity demonstrates how to use the stack to store local variables and pass data between functions in RISC-V assembly.
.global _start

foo:
    addi sp, sp, -8
    sw ra, 4(sp)

    li t2, 5
    sw t2, 0(sp)     #addi t0, t0, 5
    
    mv a0, sp
    jal inc_var
    
    lw ra, 4(sp)

    addi sp, sp, 8
    
    ret
    
inc_var:
    lw t0, 0(a0)
    addi t0, t0, 7
    sw t0, 0(a0)
    ret

_start:
    
    jal foo

end:
    li a0, 0
    li a7, 93
    ecall
