type dir = N | S | E | O ;; (* pour faciliter les directions (Nord, Sud, ... *)

(* renvoie l'erreur @err *)
val general_error : exn -> unit ;;

(* Affiche un char array array *)
val affiche_2D_array : char array array -> unit ;;

(* Affiche un fichier avec son nom *)
val print_with_filename : string -> unit ;;

(* Affiche la grille "binaire" sous format souhaité en placant le START et le END *)
val affichage: int array array -> int -> int -> unit ;;