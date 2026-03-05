type reg =
  | Zero
  | V0
  | A0 
  | A1
  | T0   
  | SP   
  | FP
  | RA

type label = string

type instr =
  | Li    of reg * int
  | La    of reg * label
  | Syscall
  | Move  of reg * reg
  | Xori    of reg * reg * int
  | Push    of reg
  | Pop     of reg
  | And_op  of reg * reg * reg
  | Or_op   of reg * reg * reg
  | Add_op  of reg * reg * reg
  | Sub_op  of reg * reg * reg
  | Mul_op  of reg * reg * reg
  | Div_op  of reg * reg * reg
  | Mod_op  of reg * reg * reg
  | Slt     of reg * reg * reg  
  | Sgt     of reg * reg * reg  
  | Seq     of reg * reg * reg  
  | Lw      of reg * int * reg
  | Sw      of reg * int * reg
  | Label of label
  | Beqz    of reg * label   
  | B       of label


type directive =
  | Asciiz of string

type decl = label * directive

type asm = { text: instr list ; data: decl list ;}

let ps = Printf.sprintf 

let fmt_reg = function
  | Zero -> "$zero"
  | V0   -> "$v0"
  | A0   -> "$a0" 
  | A1   -> "$a1"
  | T0   -> "$t0"
  | SP   -> "$sp"
  | FP -> "$fp"
  | RA -> "$ra"

let fmt_instr = function
  | Li (r, i) -> ps "  li %s, %d" (fmt_reg r) i
  | La (r, l)   -> ps "  la %s, %s" (fmt_reg r) l 
  | Syscall     -> "  syscall" 
  | Move (r1, r2) -> ps "  move %s, %s" (fmt_reg r1) (fmt_reg r2)
  | Xori (r1, r2, i)  -> ps "  xori %s, %s, %d" (fmt_reg r1) (fmt_reg r2) i
  | Push r            -> ps "  addi $sp, $sp, -4\n  sw %s, 0($sp)" (fmt_reg r)
  | Pop r             -> ps "  lw %s, 0($sp)\n  addi $sp, $sp, 4" (fmt_reg r)
  | And_op (r1,r2,r3) -> ps "  and %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Or_op (r1,r2,r3)  -> ps "  or %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Add_op (r1,r2,r3) -> ps "  add %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Sub_op (r1,r2,r3) -> ps "  sub %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Mul_op (r1,r2,r3) -> ps "  mul %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Div_op (r1,r2,r3) -> ps "  div %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Mod_op (r1,r2,r3) -> ps "  rem %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Slt (r1,r2,r3) -> ps "  slt %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Sgt (r1,r2,r3) -> ps "  sgt %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Seq (r1,r2,r3) -> ps "  seq %s, %s, %s" (fmt_reg r1) (fmt_reg r2) (fmt_reg r3)
  | Lw (r1, offset, r2) -> ps "  lw %s, %d(%s)" (fmt_reg r1) offset (fmt_reg r2)
  | Sw (r1, offset, r2) -> ps "  sw %s, %d(%s)" (fmt_reg r1) offset (fmt_reg r2)
  | Beqz (r, l) -> ps "  beqz %s, %s" (fmt_reg r) l
  | B l -> ps "  b %s" l
  | Label l -> ps "%s:" l




  
let fmt_dir = function
  | Asciiz (s) -> ps ".asciiz \"%s\"" s

let emit oc asm =
  Printf.fprintf oc ".text\n.globl main\nmain:\n" ;
  List.iter (fun i -> Printf.fprintf oc "%s\n" (fmt_instr i)) asm.text ;
  Printf.fprintf oc "  li $v0, 10\n  syscall\n" ;  
  Printf.fprintf oc "\n.data\n" ;
  List.iter (fun (l, d) -> Printf.fprintf oc "%s: %s\n" l (fmt_dir d)) asm.data
