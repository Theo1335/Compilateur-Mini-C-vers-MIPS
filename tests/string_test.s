.text
.globl main
main:
  la $v0, str_1
  move $a0, $v0
  li $v0, 4
  syscall
  li $v0, 10
  syscall

.data
str_1: .asciiz "Hello World"
