(* renvoie l'erreur @err *)
let general_error (err : exn) : unit =
  failwith (Printexc.to_string err)
;;

(*
* @file: in_chanel -> fichier ouvert en lecture 
* @return -> affiche le contenu de @file ligne par ligne
*
* Si erreur alors "general_error err"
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
      general_error err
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
let read_and_print (filename : string) : unit =
    try
      let file = open_in filename in
      dump_file file
    with
    | err -> general_error err
;;

(* ****************|  Ligne de commande  |******************* *)

match Array.to_list Sys.argv with
  [ _; "--help" ] -> display_help_message()
  | [ _; "print"; file ] -> read_and_print file
  | [ _; "solve"; file ] -> failwith "Faire solve_lab file"(* solve_lab file *)
  | [ _; "random"; n; m; r] ->  failwith "Faire generer_lab n m r"
  | _ -> failwith "ligne de commande invalide"
;;

