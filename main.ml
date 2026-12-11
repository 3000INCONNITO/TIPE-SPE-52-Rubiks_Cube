(* main.ml : tests et integration (fourni) *)

let () = Corners.test ()

(* let time name f =
  let t0 = Sys.time () in
  let r = f () in
  Printf.printf "[%s] %.1f s\n%!" name (Sys.time () -. t0);
  r

let () =
  Random.init 2026;
  time "corners" Corners.test;
  time "rank" Rank.test;
  time "labelled" Labelled.test;
  time "bfs (Direct)" (fun () ->
    let module T = Bfs.Test (Labelled.Direct) in T.run ());
  time "compact" Compact.test;
  time "commut" Commut.test;
  time "solveur" (fun () ->
    let module T = Commut.Test (Labelled.Direct) in T.run ());
  time "bench" Bench.run *)
