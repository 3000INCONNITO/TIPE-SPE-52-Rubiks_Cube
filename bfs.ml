(* bfs.ml : table des distances et mots minimaux   (DM, F2)
   Foncteur sur n'importe quel LABELLED_GROUP : tourne sur Direct
   puis sur la structure compacte. *)

module Make (G : Labelled.LABELLED_GROUP) = struct
  let unknown = 255

  (* Q19 *) let distances (gens : int array) : Bytes.t = Todo.todo 19
  (* Q20 *) let distribution (d : Bytes.t) : int array = Todo.todo 20
  (* Q21 *) let diameter (d : Bytes.t) : int = Todo.todo 21
  (* Q22 *) let solving_word (d : Bytes.t) (gens : (string * int) array)
              (g : int) : string list = Todo.todo 22
end

(* valeurs de la litterature (Cooperman et al.), somme = 3 674 160 *)
let htm_oracle = [|1;9;54;321;1847;9992;50136;227536;870072;1887748;623800;2644|]
let qtm_oracle = [|1;6;27;120;534;2256;8969;33058;114149;360508;930588;1350852;782536;90280;276|]

module Test (G : Labelled.LABELLED_GROUP) = struct
  module B = Make (G)
  let check (name : string) (gens : (string * Corners.t) array)
            (oracle : int array) (diam : int) =
    let gl = Labelled.gen_labels gens in
    let d = B.distances (Array.map snd gl) in
    let dist = B.distribution d in
    assert (dist = oracle);
    assert (B.diameter d = diam);
    assert (Array.fold_left (+) 0 dist = G.order);
    for _i = 1 to 1000 do
      let l = Random.int G.order in
      let w = B.solving_word d gl l in
      let p = Rank.unlabel l in
      let s = Corners.of_word (String.concat " " w) in
      assert (Corners.equal (Corners.mul p s) Corners.identity);
      assert (List.length w = Char.code (Bytes.get d l))
    done;
    Printf.printf "bfs %s : OK (diametre %d)\n%!" name diam
  let run () =
    check "QTM" Corners.gens_qtm qtm_oracle 14;
    check "HTM" Corners.gens_htm htm_oracle 11
end
