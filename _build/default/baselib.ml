open Ast

module Env = Map.Make(String)

(* Types des fonctions built-in *)
let _types_ =
  Env.of_seq
    (List.to_seq
       [ 
         "%add", Func_t (Int_t, [ Int_t ; Int_t ])
       ; "%sub", Func_t (Int_t, [ Int_t ; Int_t ])
       ; "%mul", Func_t (Int_t, [ Int_t ; Int_t ])
       ; "%div", Func_t (Int_t, [ Int_t ; Int_t ])
       ; "%mod", Func_t (Int_t, [ Int_t ; Int_t ])
       ; "%eq",  Func_t (Bool_t, [ Int_t ; Int_t ])
       ; "%neq", Func_t (Bool_t, [ Int_t ; Int_t ])
       ; "%lt",  Func_t (Bool_t, [ Int_t ; Int_t ])
       ; "%gt",  Func_t (Bool_t, [ Int_t ; Int_t ])
       ; "%lte", Func_t (Bool_t, [ Int_t ; Int_t ])
       ; "%gte", Func_t (Bool_t, [ Int_t ; Int_t ])
       ; "%and", Func_t (Bool_t, [ Bool_t ; Bool_t ])
       ; "%or",  Func_t (Bool_t, [ Bool_t ; Bool_t ])
       ; "%not", Func_t (Bool_t, [ Bool_t ])
       
       ; "print_int",    Func_t (Unit_t, [ Int_t ])
       ; "print_bool",   Func_t (Unit_t, [ Bool_t ])
       ; "print_string", Func_t (Unit_t, [ String_t ])
       ; "read_int",     Func_t (Int_t, [])
       ; "read_string",  Func_t (String_t, [])
    ])

let builtins = [
  "%add"; "%sub"; "%mul"; "%div"; "%mod";
  "%eq"; "%neq"; "%lt"; "%gt"; "%lte"; "%gte";
  "%and"; "%or"; "%not";
  "print_int"; "print_bool"; "print_string";
  "read_int"; "read_string"
]

let is_builtin name = List.mem name builtins
