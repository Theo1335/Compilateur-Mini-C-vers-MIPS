.text
.globl main
main:
  li $v0, 0
  addi $sp, $sp, -4
  sw $v0, 0($sp)
while_1:
  lw $v0, 0($sp)
  addi $sp, $sp, -4
  sw $v0, 0($sp)
  li $v0, 5
  lw $t0, 0($sp)
  addi $sp, $sp, 4
  slt $v0, $t0, $v0
  beqz $v0, endwhile_2
  lw $v0, 0($sp)
  move $a0, $v0
  li $v0, 1
  syscall
  lw $v0, 0($sp)
  addi $sp, $sp, -4
  sw $v0, 0($sp)
  li $v0, 1
  lw $t0, 0($sp)
  addi $sp, $sp, 4
  add $v0, $t0, $v0
  sw $v0, 0($sp)
  b while_1
endwhile_2:
  li $v0, 10
  syscall

.data
