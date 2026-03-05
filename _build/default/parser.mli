type token =
  | Lint of (int)
  | Lbool of (bool)
  | Lstring of (string)
  | Lident of (string)
  | Lend
  | Lpar
  | Rpar
  | Lbrace
  | Rbrace
  | Land
  | Lor
  | Lnot
  | Lplus
  | Lsous
  | Lmul
  | Ldiv
  | Lmod
  | Llet
  | Lequal
  | Lsemicolon
  | Lcomma
  | Lassign
  | Lif
  | Lthen
  | Lelse
  | Lwhile
  | Ldo
  | Lless
  | Lgreater
  | Lequalequal

val prog :
  (Lexing.lexbuf  -> token) -> Lexing.lexbuf -> Ast.Syntax.expr
