(* rank.ml : numeroter les elements de G par 0..n-1   (DM, A3, D6, E1)
   label g = 729 * (rang de perm) + (rang de ori)
   - rang de perm : ordre lexicographique (code de Lehmer), dans [0, 5040)
   - rang de ori  : base 3 sur les coordonnees 0..5 (la 7e est imposee)
   L'identite a l'etiquette 0 ; N (pures torsions) = etiquettes 0..728. *)

let order = 3_674_160   (* 7! * 3^6 *)

(* Q10 *) let fact (k : int) : int = Todo.todo 10
(* Q11 *) let rank_perm (p : int array) : int = Todo.todo 11
(* Q12 *) let unrank_perm (r : int) : int array = Todo.todo 12
(* Q13 *) let rank_ori (o : int array) : int = Todo.todo 13
(* Q14 *) let unrank_ori (r : int) : int array = Todo.todo 14
(* Q15 *) let label (g : Corners.t) : int = Todo.todo 15
(* Q16 *) let unlabel (l : int) : Corners.t = Todo.todo 16

let test () =
  assert (fact 0 = 1 && fact 5 = 120 && fact 7 = 5040);
  assert (rank_perm (Array.init 7 (fun i -> i)) = 0);
  assert (rank_perm [|6;5;4;3;2;1;0|] = 5039);
  assert (rank_perm [|0;1;2;3;4;6;5|] = 1);
  for k = 0 to 5039 do assert (rank_perm (unrank_perm k) = k) done;
  for k = 0 to 728 do
    let o = unrank_ori k in
    assert ((Array.fold_left (+) 0 o) mod 3 = 0 && rank_ori o = k)
  done;
  assert (label Corners.identity = 0);
  assert ((unlabel 728).Corners.perm = Corners.identity.Corners.perm);
  for l = 0 to order - 1 do assert (label (unlabel l) = l) done;
  print_endline "rank : OK"
