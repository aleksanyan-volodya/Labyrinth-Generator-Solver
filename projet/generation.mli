type dir = N | S | E | O ;; (* pour faciliter les directions (Nord, Sud, ... *)

val dir_valeur: dir -> int ;;

val dx: dir -> int ;;

val dy: dir -> int ;;

val opposee: dir -> dir ;;

(* Algo de Backstage pour creer le laby.
* La fonction utilise le backtracking pour creer le laby, 
* mais egalement les operateurs binaires pour l'affichage  *)
val affichage_stylee: int array array -> int -> (int*int) -> (int*int) ->unit ;;
val shuffle: dir array -> dir array ;;
val backstage_generation_bis : int -> int -> int -> int -> int array array -> unit ;;
val backstage_generation : int -> int -> int array array ;;
