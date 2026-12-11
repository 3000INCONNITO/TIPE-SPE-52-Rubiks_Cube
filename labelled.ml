(* labelled.ml : G vu comme boite noire (ordre, neutre, produit sur etiquettes)
   (DM, D0 et F1).  La structure compacte (compact.ml) aura la meme vue. *)

module type LABELLED_GROUP = sig
  val order : int
  val one : int
  val mul : int -> int -> int          (* mul a b = a puis b *)
end

module Direct : LABELLED_GROUP = struct
  let order = Rank.order
  let one = Rank.label Corners.identity
  (* Q17 *) let mul (a : int) (b : int) : int = Todo.todo 17
end

(* Q18 *)
let gen_labels (gens : (string * Corners.t) array) : (string * int) array =
  Todo.todo 18

let test () =
  assert (Direct.one = 0 && Direct.order = Rank.order);
  for _i = 1 to 100_000 do
    let a = Random.int Direct.order and b = Random.int Direct.order
    and c = Random.int Direct.order in
    assert (Direct.mul Direct.one a = a && Direct.mul a Direct.one = a);
    assert (Direct.mul (Direct.mul a b) c = Direct.mul a (Direct.mul b c))
  done;
  let g = gen_labels Corners.gens_qtm in
  assert (Array.length g = 6 && fst g.(0) = "U" && snd g.(0) = Rank.label Corners.u);
  print_endline "labelled : OK"
