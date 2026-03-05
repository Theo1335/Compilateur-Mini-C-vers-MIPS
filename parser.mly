%{
  open Ast
  open Ast.Syntax
%}

%token <int> Lint
%token <bool> Lbool
%token <string> Lstring
%token <string> Lident
%token Lend
%token Lpar Rpar
%token Lbrace Rbrace
%token Land   
%token Lor     
%token Lnot   
%token Lplus   
%token Lsous
%token Lmul
%token Ldiv
%token Lmod
%token Llet 
%token Lequal 
%token Lsemicolon
%token Lcomma
%token Lassign
%token Lif Lthen Lelse 
%token Lwhile Ldo
%token Lless Lgreater Lequalequal


%right Lsemicolon
%right Lassign
%left Lor        
%left Land
%left Lequalequal Lless Lgreater
%left Lplus Lsous      
%left Lmul Ldiv Lmod
%nonassoc Lnot

%start prog



%type <Ast.Syntax.expr> prog

%%

prog:
| expr Lend { $1 }
;



expr:
| Lint {
  Int { value = $1 ; pos = Parsing.rhs_start_pos 1 }
}
| Lbool {
    Bool { value = $1 ; pos = Parsing.rhs_start_pos 1 }
  }
| Lstring {
    String { value = $1 ; pos = Parsing.rhs_start_pos 1 }
  }
| Lident Lpar expr Rpar {
    Call { func = $1 ; arg = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| Lident Lpar Rpar {
    Call { func = $1 ; arg = Int { value = 0 ; pos = Parsing.rhs_start_pos 1 } ; pos = Parsing.rhs_start_pos 1 }
  }
| Lident {
    Var { name = $1 ; pos = Parsing.rhs_start_pos 1 }
  }
| Llet Lident Lequal expr Lsemicolon expr {
    Seq { first = Let { name = $2 ; value = $4 ; pos = Parsing.rhs_start_pos 1 } ; second = $6 ; pos = Parsing.rhs_start_pos 1 }
  }
| Llet Lident Lequal expr {
    Let { name = $2 ; value = $4 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lsemicolon expr {
    Seq { first = $1 ; second = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| Lnot expr {
    Not { arg = $2 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Land expr {
    And { left = $1 ; right = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lor expr {
    Or { left = $1 ; right = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lplus expr {
    Add { left = $1 ; right = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lsous expr {
    Sub { left = $1 ; right = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lmul expr {
    Mul { left = $1 ; right = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Ldiv expr {
    Div { left = $1 ; right = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lmod expr {
    Mod { left = $1 ; right = $3 ; pos = Parsing.rhs_start_pos 1 }
  }
| Lident Lassign expr {
    Assign { name = $1; value = $3; pos = Parsing.rhs_start_pos 1 }
  }
| Lif expr Lthen expr Lelse expr {
    If { cond = $2; then_branch = $4; else_branch = Some $6; pos = Parsing.rhs_start_pos 1 }
  }
| Lif expr Lthen expr {
    If { cond = $2; then_branch = $4; else_branch = None; pos = Parsing.rhs_start_pos 1 }
  }
| Lwhile expr Ldo expr {
    While { cond = $2; body = $4; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lless expr {
    Less { left = $1; right = $3; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lgreater expr {
    Greater { left = $1; right = $3; pos = Parsing.rhs_start_pos 1 }
  }
| expr Lequalequal expr {
    Equal { left = $1; right = $3; pos = Parsing.rhs_start_pos 1 }
  }
| Lpar expr Rpar {
    $2
  }

;
