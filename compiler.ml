open Ast.IR
open Mips
open Baselib

module Env = Map.Make(String)

let string_counter = ref 0

let new_string_label () =
  incr string_counter;
  "str_" ^ string_of_int !string_counter

let rec compile_expr e env data =
  match e with
  | Int n  -> ([ Li (V0, n) ], data)
  | Bool b -> ([ Li (V0, if b then 1 else 0) ], data)
  | String s -> 
      let label = new_string_label () in
      let new_data = (label, Asciiz s) :: data in
      ([ La (V0, label) ], new_data)
  | Call (func, arg) ->
      if not (is_builtin func) then
        failwith ("Fonction inconnue: " ^ func);
      
      let (arg_code, data') = compile_expr arg env data in
      let code = (match func with
      | "print_int" ->
          arg_code @ [ Move (A0, V0); Li (V0, 1); Syscall; ]
      | "print_bool" ->
          arg_code @ [ Move (A0, V0); Li (V0, 1); Syscall; ]
      | "print_string" ->
          arg_code @ [ Move (A0, V0); Li (V0, 4); Syscall; ]  
      | "read_int" ->
           [ Li (V0, 5); Syscall ]  
      | "read_string" ->
           [ La (A0, "input_buffer"); Li (A1, 256); Li (V0, 8); Syscall; La (V0, "input_buffer") ]
      | _ -> failwith ("Built-in non implémentée: " ^ func)) in
      (code, data')
  | Var name ->
      (match Env.find_opt name env with
       | Some offset -> ([ Lw (V0, offset, SP) ], data)
       | None -> failwith ("Variable non trouvée: " ^ name))
  | Let (_, value) ->
      let (value_code, data') = compile_expr value env data in
      (value_code @ [ Push V0 ], data')
  | Seq (first, second) ->
      let (first_code, data', new_env) = 
        match first with
        | Let (name, value) -> 
            let (value_code, d) = compile_expr value env data in
            let shifted_env = Env.map (fun offset -> offset + 4) env in
            let updated_env = Env.add name 0 shifted_env in
            (value_code @ [ Push V0 ], d, updated_env)
        | _ -> 
            let (code, d) = compile_expr first env data in
            (code, d, env)
      in
      let (second_code, data'') = compile_expr second new_env data' in
      (first_code @ second_code, data'')
  | Not arg ->
      let (arg_code, data') = compile_expr arg env data in
      (arg_code @ [ Xori (V0, V0, 1) ], data')
  | And (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; And_op (V0, T0, V0) ], data'')
  | Or (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Or_op (V0, T0, V0) ], data'')
  | Add (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Add_op (V0, T0, V0) ], data'')
  | Sub (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Sub_op (V0, T0, V0) ], data'')
  | Mul (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Mul_op (V0, T0, V0) ], data'')
  | Div (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Div_op (V0, T0, V0) ], data'')
  | Mod (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Mod_op (V0, T0, V0) ], data'')
  | Assign (name, value) ->
      let (value_code, data') = compile_expr value env data in
      (match Env.find_opt name env with
       | Some offset -> (value_code @ [ Sw (V0, offset, SP) ], data')
       | None -> failwith ("Variable inconnue: " ^ name))
  | If (cond, then_branch, else_branch) ->
      let label_counter = ref 0 in
      let new_label prefix =
        incr label_counter;
        prefix ^ string_of_int !label_counter
      in
      let (cond_code, data') = compile_expr cond env data in
      let (then_code, data'') = compile_expr then_branch env data' in
      (match else_branch with
       | Some else_expr ->
           let (else_code, data''') = compile_expr else_expr env data'' in
           let else_label = new_label "else_" in
           let end_label = new_label "endif_" in
           (cond_code @
           [ Beqz (V0, else_label) ] @
           then_code @
           [ B end_label; Label else_label ] @
           else_code @
           [ Label end_label ], data''')
       | None ->
           let end_label = new_label "endif_" in
           (cond_code @
           [ Beqz (V0, end_label) ] @
           then_code @
           [ Label end_label ], data''))
  | While (cond, body) ->
      let label_counter = ref 0 in
      let new_label prefix =
        incr label_counter;
        prefix ^ string_of_int !label_counter
      in
      let loop_label = new_label "while_" in
      let end_label = new_label "endwhile_" in
      let (cond_code, data') = compile_expr cond env data in
      let (body_code, data'') = compile_expr body env data' in
      ([ Label loop_label ] @
      cond_code @
      [ Beqz (V0, end_label) ] @
      body_code @
      [ B loop_label; Label end_label ], data'')
  | Less (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Slt (V0, T0, V0) ], data'')
  | Greater (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Sgt (V0, T0, V0) ], data'')
  | Equal (left, right) ->
      let (left_code, data') = compile_expr left env data in
      let shifted_env = Env.map (fun offset -> offset + 4) env in
      let (right_code, data'') = compile_expr right shifted_env data' in
      (left_code @ [ Push V0 ] @ right_code @ [ Pop T0; Seq (V0, T0, V0) ], data'')

let compile ir =
  let (code, data) = compile_expr ir Env.empty [] in
  { text = code; data = data }