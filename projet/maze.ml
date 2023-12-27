
(*
* @file: in_chanel -> fichier ouvert en lecture 
* @return -> affiche le contenu de @file ligne par ligne
*
* Si erreur alors "Grid.general_error err"
*)
let rec dump_file (file : in_channel) : unit =
  try
    let line = input_line file in
    Printf.printf "%s\n" line;
    dump_file file
  with
  |  End_of_file -> 
      close_in file
  | err -> 
      close_in file; 
      Grid.general_error err
;;


(*
* @c_in: in_chanel -> fichier ouvert en lecture 
* @return : string list -> une liste de strings (cf. les lignes du @c_in)
*)
let read_file (c_in : in_channel) : string list =
  let rec loop acc =
  try
    let line = input_line c_in in
    loop (line :: acc)
  with
    End_of_file -> 
      close_in c_in; 
      List.rev acc (* accumulé à l'envers *)
  in
  loop []
;;


(* ****************|  4 fonctions de base  |******************* *)

(* --help *)
let display_help_message () : unit =
	Printf.printf "Options de Maze.exe:\n";

	Printf.printf ("\nmaze.exe print <fichier.laby> : 
    lit le labyrinthe se trouvant dans le fichier fichier.laby 
    et l’affiche dans la console\n");

	Printf.printf ("\nmaze.exe solve <fichier.laby> : 
    lit le labyrinthe se trouvant dans le fichier fichier.laby et
    l’affiche dans la console en mettant en évidence le chemin du départ vers l’arrivée\n")
  ;
	Printf.printf ("\nmaze.exe random <n> <m> [r] : 
    génère un labyrinthe aléatoire de hauteur n et de largeur m
    utilise éventuellement l’entier positif r comme graine initiale 
    pour le générateur de nombres aléatoires.\n\n")
;;

(* print <file.laby> *)
let print (filename : string) : unit =
    try
      let file = open_in filename in
      dump_file file
    with
    | err -> Grid.general_error err
;;

(* ****************|  Ligne de commande  |******************* *)

match Array.to_list Sys.argv with
  [ _; "--help" ] -> display_help_message()
  | [ _; "print"; file ] -> print file
  | [ _; "solve"; file ] -> failwith "Faire solve_lab file"(* solve_lab file *)
  | [ _; "random"; n; m; r] ->  failwith "Faire generer_lab n m r"
  | _ -> failwith "ligne de commande invalide"
;;

