# "RISC-V program that converts integers to ASCII characters and prints them to standard output
# demonstrating manual decimal digit extraction and basic syscall usage."  
.global _start

print:
    la t6, map
    mv t4, t6
    mv t1, a0   #aux copia de a0(1 argumento)
    mv t3, a1
inicio:
    li t0, 0    #contador
    li t2, 0
loopSub:
    addi t1, t1, -10
    blt t1, x0, salto  #if t1 < 0 then target
    addi t0, t0, 1
    mv t2, t1
    jal x0, loopSub 
salto:
    li t5, 48
    add t5, t5, t2  #t5 resebe result modulo
    sb t5, 0(t4)
    addi t4, t4, 1  #soma t6 + 1 consecutivo pra o novo espaço do ascii do novo int
    addi a1, a1, -1
    mv t1, t0
    bnez a1, inicio

    li a0, 1
    la a1, map
    mv a2, t3
    li a7, 64
    ecall

    ret

_start:
    li a0, 53
    li a1, 2
    jal print    

end:
    li a0, 0
    li a7, 93
    ecall

map:


