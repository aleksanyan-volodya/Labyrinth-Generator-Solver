(* --help *)
let display_help_message () : unit =
	Printf.printf "Options de Maze.exe:\n";

	Printf.printf ("\nmaze.exe print <fichier.laby> : 
    lit le labyrinthe se trouvant dans le fichier fichier.laby 
    et l’affiche dans la console\n")
  ;
  Printf.printf ("\nmaze.exe print --color <fichier.laby> : 
    lit le labyrinthe se trouvant dans le fichier fichier.laby 
    et l’affiche dans la console avec l'affichage amélioré\n");

	Printf.printf ("\nmaze.exe solve <fichier.laby> : 
    lit le labyrinthe se trouvant dans le fichier fichier.laby et
    l’affiche dans la console en mettant en évidence le chemin du départ vers l’arrivée\n")
  ;
  Printf.printf ("\nmaze.exe solve --color <fichier.laby> : 
    lit le labyrinthe se trouvant dans le fichier fichier.laby et
    l’affiche dans la console en mettant en évidence le chemin du départ vers l’arrivée, en utilisant l'affichage amélioré\n")
  ;
  Printf.printf ("\nmaze.exe solve --track <fichier.laby> : 
    lit le labyrinthe se trouvant dans le fichier fichier.laby et
    l’affiche dans la console à chaque pas de l'algorithme de solution en mettant en évidence le chemin du départ vers l’arrivée, en utilisant l'affichage amélioré\n")
  ;
	Printf.printf ("\nmaze.exe random <n> <m>: 
    génère un labyrinthe aléatoire de hauteur n et de largeur m.\n")
  ;
  Printf.printf ("\nmaze.exe random --seed <n> <m> <r> : 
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
  | [ _; "print"; "--color"; file ] -> (* Affichage amélioré du labyrinthe *)
  let lab = Grid.string_to_2D_array file in
  Affichage.affiche_2D_array_couleurs lab
  | [ _; "solve"; file ] -> (* Solution normale*)
  let lab = Grid.string_to_2D_array file in
  Solve.dfs_solve lab
  | [ _; "solve"; "--color"; file ] -> (* Solution avec affichage amélioré *)
  let lab = Grid.string_to_2D_array file in
  Solve.dfs_solve_couleurs lab
  | [ _; "solve"; "--track"; file ] -> 
  let lab = Grid.string_to_2D_array file in
  Solve.dfs_solve_track lab
  | [ _; "random"; n; m] ->  
  let m = int_of_string m in 
  let n = int_of_string n in 
  let r = int_of_float (Unix.time ()) in (* Pour générer un seed différent à chaque fois*) 
    Random.init r; (* initialisation par le seed *)
    let grille = Generation.backstage_generation n m 
    in Affichage.affichage grille n m
  | [ _; "random --seed"; n; m; r] ->  (* Pour choisir le seed manuellement *)
  let m = int_of_string m in 
  let n = int_of_string n in 
  let r = int_of_string r in 
    Random.init r; (* initialisation par le seed *)
    let grille = Generation.backstage_generation n m 
    in Affichage.affichage grille n m
  | _ -> failwith "ligne de commande invalide"
;;

