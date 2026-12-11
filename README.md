# Pocket cube 2x2x2 en OCaml

Squelette du projet du sujet "Resoudre le 2x2x2 en OCaml". Chaque fonction a ecrire
appelle `Todo.todo k` (k = numero de la question) ; les `test ()` fournis font des `assert`.

## Ordre des fichiers (chacun ne depend que des precedents)

| Fichier | Role | Questions |
| --- | --- | --- |
| todo.ml | echec propre | - |
| corners.ml | le groupe G, couples (perm, ori) | Q1-Q9 |
| rank.ml | etiquettes 0..n-1 (Lehmer + base 3) | Q10-Q16 |
| labelled.ml | G en boite noire, produit direct | Q17-Q18 |
| bfs.ml | table des distances, mots minimaux | Q19-Q22 |
| compact.ml | theoremes 7 et 9 (Das et al.) | Q23-Q32 |
| commut.ml | Bertram, theoreme de Sun, solveur | Q33-Q43 |
| bench.ml | comparaisons | Q44-Q45 |
| main.ml | enchaine tous les tests (fourni) | - |

## Compiler et lancer

Avec dune :   `dune build` puis `dune exec ./main.exe`

Sans dune :
`ocamlopt todo.ml corners.ml rank.ml labelled.ml bfs.ml compact.ml commut.ml bench.ml main.ml -o main && ./main`

## Important

- Au debut le programme s'arrete avec `Question 7 a completer` : `gens_qtm` est evalue
  au chargement du module. Commence par Q1 a Q6, puis Q7 et Q8, avant de lancer `main`.
- Pour tester un seul fichier, appelle sa fonction `test ()` depuis un main provisoire.
- Les tests de `compact.ml` et de `bfs.ml` sont longs (plusieurs secondes a une minute).
