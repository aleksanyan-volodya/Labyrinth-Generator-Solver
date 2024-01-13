(* renvoie l'erreur @err *)
val general_error : exn -> unit 

(*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*+*)

(*
* @file: in_chanel -> fichier ouvert en lecture 
* @return -> affiche le contenu de @file ligne par ligne
*
* Si erreur alors "Grid.general_error err"
*)
val print_in_channel : in_channel -> unit



(*
* @c_in: in_chanel -> fichier ouvert en lecture 
* @return : string list -> une liste de strings (cf. les lignes du @c_in)
*)
val read_file_listOfStrings : in_channel -> string list


(* Prends le nom du fichier et affiche le contenu sur terminal *)
val print_with_filename : string -> unit 


(* Renvoie le nom du fichier de la forme d'un char array array *)
val string_to_2D_array: string -> char array array

(* Affiche Array 2D de chars *)
val affiche_2D_array : char array array -> unit

(* Vérifie si un Array 2D est un labyrinthe *)
val est_lab : char array array -> bool
