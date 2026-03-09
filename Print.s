# The program writes a message to the terminal using the Linux write system call.
.global _start
msg: .string "RONCADOR\n"
fimmsg:

_start:
li a0, 1
la a1, msg

la t1, msg
la t2, fimmsg

sub a2, t2, t1 

li a7, 64
ecall

li a0, 0
li a7, 93
ecall



