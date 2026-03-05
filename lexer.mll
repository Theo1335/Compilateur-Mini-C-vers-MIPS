{
  open Lexing
  open Parser

  exception Error of char
}

let num = ['0'-'9']
let alpha = ['a'-'z' 'A'-'Z']
let ident = alpha (alpha | num | '_')*

rule token = parse
| eof             { Lend }
| [ ' ' '\t' ]    { token lexbuf }
| '\n'            { Lexing.new_line lexbuf; token lexbuf }
| num+ as n       { Lint (int_of_string n) }
| "if"            { Lif }
| "then"          { Lthen }
| "else"          { Lelse }
| "while"         { Lwhile }
| "do"            { Ldo }
| "true"          { Lbool true }
| "false"         { Lbool false }
| "let"           { Llet }
| '"' ([^ '"' '\n']* as s) '"' { Lstring s }
| '('             { Lpar }
| ')'             { Rpar }
| "&&"            { Land }
| "||"            { Lor }
| '!'             { Lnot }
| '+'             { Lplus }
| '-'             { Lsous }
| '*'             { Lmul }
| '/'             { Ldiv }
| '%'             { Lmod }
| '='             { Lequal }
| ":="            { Lassign }
| '<'             { Lless }
| '>'             { Lgreater }
| "=="            { Lequalequal }
| ';'             { Lsemicolon }
| "{"             { Lbrace }
| "}"             { Rbrace }
| ","             { Lcomma }
| ident as id     { Lident id }
| _ as c          { raise (Error c) }
