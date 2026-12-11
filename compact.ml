(* compact.ml : structure de Das et al. appliquee a G   (DM, partie D)
   Chaine du schema (A') :
     N (table de Cayley, 729)
     -> K4 = N x| A4   (theoreme 7, indice 12)
     -> K5 = N x| A5   (theoreme 7, indice 5)
     -> G1 = N x| A7   (theoreme 7, indice 42)
     -> G              (theoreme 9, quotient cyclique d'ordre 2, genere par U)
   Un sous-groupe K est donne par le tableau trie de ses elements (etiquettes
   de G) ; l'etiquette locale d'un element est son indice dans ce tableau.
   gmul (produit direct) ne sert qu'a CONSTRUIRE ; le mul d'une structure
   ne travaille que sur des etiquettes locales. *)

type lstruct = { elems : int array; mul : int -> int -> int }
let size (s : lstruct) : int = Array.length s.elems

(* Q23 *) let local_of (elems : int array) (g : int) : int = Todo.todo 23
(* Q24 *) let elements_where (p : Corners.t -> bool) : int array = Todo.todo 24
(* Q25 *) let cayley_table (gmul : int -> int -> int) (elems : int array) : lstruct =
  Todo.todo 25
(* Q26 *) let extend9 (gmul : int -> int -> int) (k_elems : int array)
            (h : lstruct) (g0 : int) : lstruct = Todo.todo 26
(* Q27 *) let extend7 (gmul : int -> int -> int) (k_elems : int array)
            (h : lstruct) : lstruct = Todo.todo 27
(* Q28 *) let build_chain () : lstruct = Todo.todo 28
(* Q29 *) let space7 (ksize : int) (index : int) : int = Todo.todo 29
(* Q30 *) let space9 (ksize : int) (k : int) : int = Todo.todo 30
(* Q31 *) let chain_space () : int = Todo.todo 31
(* Q32 *) let chain_time () : int = Todo.todo 32

let test () =
  assert (space7 8748 12 = 61_524 && space7 43740 5 = 306_230);
  assert (space7 1_837_080 42 = 12_863_088 && space9 3_674_160 2 = 18_370_806);
  assert (chain_space () = 32_133_089 && chain_time () = 150);
  assert (local_of [|2;5;9;40|] 9 = 2 && local_of [|2;5;9;40|] 7 = -1);
  let even = elements_where (fun g -> Corners.sign g = 1) in
  assert (Array.length even = Rank.order / 2);
  let s = build_chain () in
  assert (size s = Rank.order && s.elems.(12345) = 12345);
  for _i = 1 to 200_000 do
    let a = Random.int Rank.order and b = Random.int Rank.order in
    assert (s.mul a b = Labelled.Direct.mul a b)
  done;
  print_endline "compact : OK"
