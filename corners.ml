(* corners.ml : le groupe G du 2x2x2, coin DLB fixe  (DM, parties 0 et A)
   Une position est un couple (perm, ori) :
   - perm.(i) = destination de la piece qui est en i
   - ori.(i)  = torsion (mod 3) ajoutee a cette piece
   Produit "g puis h" :
     (g h).perm.(i) = h.perm.(g.perm.(i))
     (g h).ori.(i)  = g.ori.(i) + h.ori.(g.perm.(i))   (mod 3)
   Coins : 0=UFR 1=UFL 2=UBL 3=UBR 4=DFR 5=DFL 6=DBR  (DLB est fixe) *)

type t = { perm : int array; ori : int array }

let n = 7
let identity : t = { perm = Array.init n (fun i -> i); ori = Array.make n 0 }
let equal (g : t) (h : t) : bool = g.perm = h.perm && g.ori = h.ori

(* ---- Donnees fournies ---- *)
let u : t = { perm = [|1;2;3;0;4;5;6|]; ori = [|0;0;0;0;0;0;0|] }
let r : t = { perm = [|3;1;2;6;0;5;4|]; ori = [|1;0;0;2;2;0;1|] }
let f : t = { perm = [|4;0;2;3;5;1;6|]; ori = [|2;1;0;0;1;2;0|] }

(*Composition: a(b(x))*)
let compose(a: int array)(b: int array): int array =
	let length = Array.length a in
	let res = Array.make length 0 in
	assert(Array.length b = length);
	for i = 0 to (length - 1) do
		res.(i) <- a.(b.(i))
	done;
	res	

(*Inversion d'une permutation: a^(-1)*)
let inverse_perm(a: int array): int array =
	let length = Array.length a in
	let res = Array.make length 0 in
	for i = 0 to (length - 1) do
		res.(a.(i)) <- i
	done;
	res

(*Addition: (a+b)(x)*)
let add_mod_3(a: int array)(b: int array): int array =
	let length = Array.length a in
	let res = Array.make length 0 in
	assert(Array.length b = length);
	for i = 0 to (length - 1) do
		res.(i) <- (a.(i) + b.(i) + 3) mod 3
	done;
	res

(*Produit par un scalaire de Z/3Z: sxf*)
let scalar_mult_mod_3(a: int array)(x: int): int array =
	Array.init (Array.length a) (fun i -> (x*a.(i)) mod 3 )

(*Produit de deux éléments du groupe constructible*)
let mul (g: t)(h: t) : t =
	{
		perm = compose h.perm g.perm; 
		ori = add_mod_3 (g.ori) (compose h.ori g.perm)
	}

(*Inverse d'un élément du groupe construtible*)
let inv (g : t) : t = 
	let perm' = inverse_perm g.perm in
	{
		perm = perm';
		ori = scalar_mult_mod_3 (compose g.ori perm') (-1)
	}


(*Puissance par exponentiation rapide: g^k pour k >= 0*)
let rec power (g : t)(k: int): t =
	assert(k >= 0);
	match k with
	| 0 -> identity
	| _ -> begin
		let y = power g (k/2) in
		if (k mod 2) = 0 then (
			mul y y
		) else (
			mul g (mul y y)
		)
	end


(*Morphisme phi: renvoie la somme des torsions dans Z/3Z *)
let phi (g: t): int =
	Array.fold_left (
		fun acc x -> (acc + x) mod 3
	) 0 g.ori

(*Morphisme de signature: renvoie (-1)^(nombre d'inversions)*)
let sign (g: t): int =
	let eps = ref 1 in
	for i = 0 to (n-1) do
		for j = i+1 to (n-1) do
			if g.perm.(i) > g.perm.(j) then (
				eps := !eps * (-1)
			)
		done;
	done;
	!eps

(*Caractérisation du groupe du Rubiks Cube 2x2: G = ker(Phi)*)
let in_g (g: t): bool =
	phi g = 0


(*Liste des quarts de tour: U, R, F et leurs inverses*)
let gens_qtm: (string*t) array = 
	[|
		("U", u); ("U'", inv u);
		("R", r); ("R'", inv r);
		("F", f); ("F'", inv f)
	|]

(*Liste de tous les tours possibles.*)
let gens_htm: (string * t) array = 
	[|
		("U", u); ("U'", inv u); ("U2", mul u u);
		("R", r); ("R'", inv r); ("R2", mul u u);
		("F", f); ("F'", inv f); ("F2", mul u u)
	|]

(*Récupère la permutation associée à une lettre*)
exception Found of t
let get_perm(word: string): t =
	try
		for i = 0 to 8 do
			let (w, p) = gens_htm.(i) in
			if w = word then (
				raise (Found p)
			)
		done;
		failwith "not found"
	with Found p -> p


(*Renvoie la permutation associée à un mot sur U, R, F*)
let of_word (w: string): t =
	let words = String.split_on_char ' ' w in
	List.fold_left (
		fun perm w ->
			match w with
			| "U" ->  mul perm (get_perm "U")
			| "U'" -> mul perm (get_perm "U'")
			| "U2" -> mul perm (get_perm "U2")
			
			| "R" ->  mul perm (get_perm "R")
			| "R'" -> mul perm (get_perm "R'")
			| "R2" -> mul perm (get_perm "R2")
			
			| "F" ->  mul perm (get_perm "F")
			| "F'" -> mul perm (get_perm "F'")
			| "F2" -> mul perm (get_perm "F2")

			| "" -> perm

			| _ -> failwith "error"
	) identity words

(* ---- Tests fournis ---- *)
let test () =
	assert (equal (mul identity u) u);
	assert (equal (mul u (inv u)) identity);
	assert (equal (power u 4) identity && not (equal (power u 2) identity));
	assert (equal (power r 4) identity && equal (power f 4) identity);
	assert (phi u = 0 && phi r = 0 && phi f = 0);
  assert (sign u = -1 && sign (mul u u) = 1);
  assert (Array.length gens_qtm = 6 && Array.length gens_htm = 9);
  assert (fst gens_qtm.(1) = "U'" && equal (snd gens_qtm.(1)) (inv u));
  assert (equal (of_word "") identity);
  assert (equal (of_word "R U R' U'") (mul (mul r u) (mul (inv r) (inv u))));
  assert (equal (of_word "U2") (mul u u));
  (* le supertwist n'est pas dans G (A4) *)
  let t = { perm = identity.perm; ori = Array.make n 1 } in
  assert (phi t = 1 && not (in_g t));
  print_endline "corners : OK"
