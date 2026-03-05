.text
.globl main
main:
  li $v0, 42
  move $a0, $v0
  li $v0, 1
  syscall
  li $v0, 10
  syscall

.data
