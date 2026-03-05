.text
.globl main
main:
func_add10:
  lw $v0, 4($sp)
  addi $sp, $sp, -4
  sw $v0, 0($sp)
  li $v0, 10
  lw $t0, 0($sp)
  addi $sp, $sp, 4
  add $v0, $t0, $v0
  jr $ra
  li $v0, 5
  addi $sp, $sp, -4
  sw $v0, 0($sp)
  jal func_add10
  lw $t0, 0($sp)
  addi $sp, $sp, 4
  move $a0, $v0
  li $v0, 1
  syscall
  move $a0, $v0
  li $v0, 1
  syscall
 
.data
