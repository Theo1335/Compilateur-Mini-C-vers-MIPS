open Ast
open Ast.IR


exception Error of string * Lexing.position

module Env = Map.Make(String)

let rec analyze_expr expr env =
  match expr with
  | Syntax.Int n -> Int n.value
  | Syntax.Bool n -> Bool n.value
  | Syntax.String n -> String n.value
  | Syntax.Call c -> 
      if not (Baselib.is_builtin c.func) then
        raise (Error ("Fonction inconnue: " ^ c.func, c.pos));
      Call (c.func, analyze_expr c.arg env)
  | Syntax.Var v -> 
      (match Env.find_opt v.name env with
       | Some _ -> Var v.name
       | None -> raise (Error ("Variable non définie: " ^ v.name, v.pos)))
  | Syntax.Let l -> 
      Let (l.name, analyze_expr l.value env)
  | Syntax.Seq s -> 
      let first_ir = analyze_expr s.first env in
      let new_env = match s.first with
        | Syntax.Let l -> Env.add l.name () env
        | _ -> env
      in
      Seq (first_ir, analyze_expr s.second new_env)
  | Syntax.Not n -> Not (analyze_expr n.arg env)
  | Syntax.And a -> And (analyze_expr a.left env, analyze_expr a.right env)
  | Syntax.Or o -> Or (analyze_expr o.left env, analyze_expr o.right env)
  | Syntax.Add a -> Add (analyze_expr a.left env, analyze_expr a.right env)
  | Syntax.Sub s -> Sub (analyze_expr s.left env, analyze_expr s.right env)
  | Syntax.Mul m -> Mul (analyze_expr m.left env, analyze_expr m.right env)
  | Syntax.Div d -> Div (analyze_expr d.left env, analyze_expr d.right env)
  | Syntax.Mod m -> Mod (analyze_expr m.left env, analyze_expr m.right env)
  | Syntax.Assign a ->
      (match Env.find_opt a.name env with
       | Some _ -> Assign (a.name, analyze_expr a.value env)
       | None -> raise (Error ("Variable non déclarée: " ^ a.name, a.pos)))
  | Syntax.If i ->
      let cond_ir = analyze_expr i.cond env in
      let then_ir = analyze_expr i.then_branch env in
      let else_ir = Option.map (fun e -> analyze_expr e env) i.else_branch in
      If (cond_ir, then_ir, else_ir)
  | Syntax.While w ->
      let cond_ir = analyze_expr w.cond env in
      let body_ir = analyze_expr w.body env in
      While (cond_ir, body_ir)
  | Syntax.Less l ->
      Less (analyze_expr l.left env, analyze_expr l.right env)
  | Syntax.Greater g ->
      Greater (analyze_expr g.left env, analyze_expr g.right env)
  | Syntax.Equal e ->
      Equal (analyze_expr e.left env, analyze_expr e.right env)

let analyze parsed =
  analyze_expr parsed Env.empty