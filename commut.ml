(* commut.ml : theoreme de Sun et solveur par commutateur   (DM, B, C, F3)
   M = CA CB CO (Bertram), conjugateur CX, correction par le supertwist :
   M = [CA, CX T^k]. *)

(* Une permutation de {0..6} est un int array ; compose p q = p puis q *)
(* Q33 *) let compose (p : int array) (q : int array) : int array = Todo.todo 33
(* Q34 *) let inverse_perm (p : int array) : int array = Todo.todo 34
(* Q35 *) let is_seven_cycle (p : int array) : bool = Todo.todo 35
(* Q36 *) let all_seven_cycles () : int array list = Todo.todo 36
(* Q37 *) let bertram (pi : int array) : (int array * int array) list = Todo.todo 37
(* Q38 *) let cycle_list (p : int array) : int array = Todo.todo 38

let supertwist : Corners.t =
  { Corners.perm = Corners.identity.Corners.perm; ori = Array.make 7 1 }

(* Q39 *) let commutator (x : Corners.t) (y : Corners.t) : Corners.t = Todo.todo 39
(* Q40 *) let candidates (m : Corners.t) : (Corners.t * Corners.t) list = Todo.todo 40

let random_even () =
  let g = ref Corners.identity in
  for _i = 1 to 20 do
    let (_, s) = Corners.gens_qtm.(Random.int 6) in
    g := Corners.mul !g s
  done;
  !g

let test () =
  assert (compose [|1;2;0;3;4;5;6|] [|1;0;2;3;4;5;6|] = [|0;2;1;3;4;5;6|]);
  assert (inverse_perm [|1;2;0;3;4;5;6|] = [|2;0;1;3;4;5;6|]);
  assert (is_seven_cycle [|1;2;3;4;5;6;0|]);
  assert (not (is_seven_cycle [|1;0;3;2;5;4;6|]));
  assert (List.length (all_seven_cycles ()) = 720);
  assert (cycle_list [|1;2;3;4;5;6;0|] = [|0;1;2;3;4;5;6|]);
  let id = Corners.identity.Corners.perm in
  assert (List.length (bertram id) = 720);
  for _i = 1 to 200 do
    let m = random_even () in
    assert (Corners.sign m = 1);
    let cs = candidates m in
    assert (List.length cs = 7 * List.length (bertram m.Corners.perm));
    List.iter (fun (x, y) ->
      assert (Corners.in_g x && Corners.in_g y);
      assert (Corners.equal (commutator x y) m)) cs
  done;
  print_endline "commut : OK"

(* ---- Le solveur (depend de la table de distances) ---- *)

(* fourni : le nom de l'inverse d'un mouvement *)
let inverse_name (s : string) : string =
  let l = String.length s in
  if s.[l - 1] = '2' then s
  else if s.[l - 1] = '\'' then String.sub s 0 (l - 1)
  else s ^ "'"

module Solver (G : Labelled.LABELLED_GROUP) = struct
  module B = Bfs.Make (G)
  (* Q41 *) let word_of_element (d : Bytes.t) (gens : (string * int) array)
              (g : Corners.t) : string list = Todo.todo 41
  (* Q42 *) let cancel (w : string list) : string list = Todo.todo 42
  (* Q43 *) let solve (d : Bytes.t) (gens : (string * int) array)
              (p : Corners.t) : string list = Todo.todo 43
end

module Test (G : Labelled.LABELLED_GROUP) = struct
  module S = Solver (G)
  let run () =
    let gl = Labelled.gen_labels Corners.gens_qtm in
    let d = S.B.distances (Array.map snd gl) in
    let total = ref 0 and worst = ref 0 in
    let trials = 2000 in
    for _i = 1 to trials do
      let p = Rank.unlabel (Random.int G.order) in
      let w = S.solve d gl p in
      let s = Corners.of_word (String.concat " " w) in
      assert (Corners.equal (Corners.mul p s) Corners.identity);
      let len = List.length w in
      total := !total + len;
      if len > !worst then worst := len
    done;
    Printf.printf "commutateur : moyenne %.1f, pire %d (borne 57)\n%!"
      (float !total /. float trials) !worst;
    assert (!worst <= 57)
end
