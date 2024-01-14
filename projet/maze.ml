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

(* ****************|  Ligne de commande  |******************* *)

match Array.to_list Sys.argv with
  [ _; "--help" ] -> 
    display_help_message()
  | [ _; "print"; file ] -> 
    Affichage.print_with_filename file
  | [ _; "solve"; file ] -> 
  let lab = Grid.string_to_2D_array file in
  Solve.dfs_solve lab
  | [ _; "solvecolor"; file ] -> 
  let lab = Grid.string_to_2D_array file in
  Solve.dfs_solve_couleurs lab
  | [ _; "random"; n; m; r] ->  
  let m = int_of_string m in 
  let n = int_of_string n in 
  let r = int_of_string r in 
    Random.init r; (* initialisation par le seed *)
    let grille = Generation.backstage_generation n m 
    in Affichage.affichage grille n m
  | _ -> failwith "ligne de commande invalide"
;;

