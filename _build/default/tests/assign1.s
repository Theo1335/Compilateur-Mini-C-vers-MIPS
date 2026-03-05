.text
.globl main
main:
  li $v0, 5
  addi $sp, $sp, -4
  sw $v0, 0($sp)
  li $v0, 10
  sw $v0, 0($sp)
  lw $v0, 0($sp)
  move $a0, $v0
  li $v0, 1
  syscall
  li $v0, 10
  syscall

.data
