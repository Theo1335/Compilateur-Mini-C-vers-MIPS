module Syntax = struct
  type expr =
    | Int of { value: int; pos: Lexing.position }
    | Bool of {value: bool; pos: Lexing.position}
    | String of {value: string; pos: Lexing.position}
    | Call of { func: string; arg: expr; pos: Lexing.position }
    | Var of { name: string; pos: Lexing.position }
    | Let of { name: string; value: expr; pos: Lexing.position }
    | Seq of { first: expr; second: expr; pos: Lexing.position }
    | Not of { arg: expr; pos: Lexing.position }
    | And of { left: expr; right: expr; pos: Lexing.position }
    | Or of { left: expr; right: expr; pos: Lexing.position }
    | Add of { left: expr; right: expr; pos: Lexing.position }
    | Sub of { left: expr; right: expr; pos: Lexing.position }
    | Mul of { left: expr; right: expr; pos: Lexing.position }
    | Div of { left: expr; right: expr; pos: Lexing.position }
    | Mod of { left: expr; right: expr; pos: Lexing.position }
    | Assign of { name: string; value: expr; pos: Lexing.position }
    | If of { cond: expr; then_branch: expr; else_branch: expr option; pos: Lexing.position }
    | While of { cond: expr; body: expr; pos: Lexing.position }
    | Less of { left: expr; right: expr; pos: Lexing.position }
    | Greater of { left: expr; right: expr; pos: Lexing.position }
    | Equal of { left: expr; right: expr; pos: Lexing.position }

    
end

type typ =
  | Int_t
  | Bool_t
  | String_t
  | Unit_t
  | Func_t of typ * typ list


module IR = struct
  type expr =
    | Int of int
    | Bool of bool
    | String of string 
    | Call of string * expr
    | Var of string
    | Let of string * expr
    | Seq of expr * expr
    | Not of expr
    | And of expr * expr
    | Or of expr * expr
    | Add of expr * expr
    | Sub of expr * expr
    | Mul of expr * expr
    | Div of expr * expr
    | Mod of expr * expr
    | Assign of string * expr
    | If of expr * expr * expr option
    | While of expr * expr
    | Less of expr * expr
    | Greater of expr * expr
    | Equal of expr * expr
end
