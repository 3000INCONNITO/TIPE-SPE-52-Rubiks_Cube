(* bench.ml : comparaisons   (DM, D7 et F4) *)

(* Q44 : temps de [trials] produits aleatoires : (direct, compact) *)
let bench_mul (s : Compact.lstruct) (trials : int) : float * float =
  Todo.todo 44

(* Q45 : longueurs moyennes en QTM : (optimal, commutateur) *)
let stats (trials : int) : float * float = Todo.todo 45

let run () =
  let s = Compact.build_chain () in
  let (td, tc) = bench_mul s 1_000_000 in
  Printf.printf "10^6 produits : Direct %.2f s, Compact %.2f s\n%!" td tc;
  let (opt, com) = stats 20_000 in
  Printf.printf "longueur moyenne (QTM) : optimal %.2f, commutateur %.2f\n%!" opt com;
  assert (abs_float (opt -. 10.67) < 0.1 && com >= opt)
