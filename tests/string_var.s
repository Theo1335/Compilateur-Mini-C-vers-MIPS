.text
.globl main
main:
  la $v0, str_1
  addi $sp, $sp, -4
  sw $v0, 0($sp)
  lw $v0, 0($sp)
  move $a0, $v0
  li $v0, 4
  syscall
  li $v0, 10
  syscall

.data
str_1: .asciiz "Bonjour"
