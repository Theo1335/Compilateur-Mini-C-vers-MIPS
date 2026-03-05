.text
.globl main
main:
  li $v0, 1
  beqz $v0, else_1
  li $v0, 1
  move $a0, $v0
  li $v0, 1
  syscall
  b endif_2
else_1:
  li $v0, 0
  move $a0, $v0
  li $v0, 1
  syscall
endif_2:
  li $v0, 10
  syscall

.data
