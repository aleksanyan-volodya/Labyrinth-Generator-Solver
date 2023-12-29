let largeur = 10;; (* c'est juste pour un test. Après ca sera donné en argument *) 
let hauteur = 10;; (* idem *)
let seed = 42;; (* idem *)

Random.init seed;; (* initialisation par le seed *)

let grille = Array.make_matrix hauteur largeur 0;; (* pour creer la matrice vide *)

type dir = N | S | E | O;; (* pour faciliter les directions (Nord, Sud, ... *)

let dir_valeur = function
  N -> 1 | S -> 2 | E -> 4 | O -> 8
;;

let dx = function 
  E -> 1 | O -> -1 | N-> 0 | S-> 0
;;

let dy = function 
  E -> 0 | O -> 0 | N-> -1 | S-> 1
;;

let opposee = function 
  E -> O | O -> E | N-> S | S-> N
;;


