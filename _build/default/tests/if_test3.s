.text
.globl main
main:
  li $v0, 1
  beqz $v0, endif_1
  li $v0, 42
  move $a0, $v0
  li $v0, 1
  syscall
endif_1:
  li $v0, 10
  syscall

.data
