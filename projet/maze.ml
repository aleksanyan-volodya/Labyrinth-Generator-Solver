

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

(* Prends le nom du fichier et affiche le contenu sur terminal *)
let print_with_filename (filename : string) : unit =
  try
    let file_in = open_in filename in
    Grid.print_in_channel file_in (*affiche le laby si possible*)
  with
    err -> Grid.general_error err
;;

(* ****************|  Ligne de commande  |******************* *)

match Array.to_list Sys.argv with
  [ _; "--help" ] -> display_help_message()
  | [ _; "print"; file ] -> print_with_filename file
  | [ _; "solve"; file ] -> failwith "Faire solve_lab file"(* solve_lab file *)
  | [ _; "random"; n; m; r] ->  failwith "Faire generer_lab n m r"
  | _ -> failwith "ligne de commande invalide"
;;

