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



(* Algo de Backstage pour creer le laby.
* La fonction utilise le backtracking pour creer le laby, 
* mais egalement les operateurs binaires pour l'affichage  *)

let rec backstage_generation cx cy grille =

  (* On shuffle l'array qui contient les 4 coordonnées *)
  (* De cette manière la generation depends de la seed entrée en argument*)
  let directions = Array.map (fun value -> (value, Random.int 3)) [|N; S; E; O|] in 
    Array.sort (fun (_, sort1) (_, sort2) -> compare sort1 sort2) directions;
  let directions = Array.map (fun (value, _) -> value) directions in


  Array.iter (fun direction ->
    let nx = cx + dx direction in (* Pour savoir de quelle mur parle-t-on (en bas) *)
    let ny = cy + dy direction in (* Pour savoir de quelle mur parle-t-on (à droite) *)
    
    if (ny >= 0) && (ny < hauteur) 
    && (nx >= 0) && (nx < largeur) 
    && grille.(ny).(nx) = 0 then begin

      grille.(cy).(cx) <- grille.(cy).(cx) lor (dir_valeur direction);
      grille.(ny).(nx) <- grille.(ny).(nx) lor (dir_valeur (opposee direction));

      (* affichage grille ; (* Cette ligne servira pour à afficher la genreration de la grille pas à pas *) *)
      backstage_generation nx ny grille
    end
  ) directions
;;

backstage_generation 0 0 grille;;