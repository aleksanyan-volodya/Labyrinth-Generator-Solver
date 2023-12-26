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
let rec dump_file (x : in_channel) : unit =
  try
    let line = input_line x in
    Printf.printf "%s\n" line;
    dump_file x
  with
  |  End_of_file -> 
      close_in x
  | err -> 
      close_in x; 
      general_error err
;;


let display_help_message () =
	Printf.printf "Options de Maze.exe:\n";
	Printf.printf "\nmaze.exe print <fichier.laby> : lit le labyrinthe se trouvant dans le fichier fichier.laby
et l’affiche dans la console\n";
	Printf.printf "\nmaze.exe solve <fichier.laby> : lit le labyrinthe se trouvant dans le fichier fichier.laby et
l’affiche dans la console en mettant en évidence le chemin du départ vers l’arrivée\n";
	Printf.printf "\nmaze.exe random <n> <m> [r] : génère un labyrinthe aléatoire de hauteur n et de largeur m,
utilisant éventuellement l’entier positif r comme graine initiale pour le générateur de nombres
aléatoires.\n\n"
;;


match Array.to_list Sys.argv with
  [ _; "--help" ] -> display_help_message()
  | [ _; "print"; fichier ] -> dump_file fichier
  | [ _; "solve"; fichier ] -> failwith "Faire solve_lab fichier"(* solve_lab fichier *)
  | [ _; "random"; n; m; r] ->  failwith "Faire generer_lab n m r"
  | _ -> failwith "ligne de commande invalide"
;;

let () =
  if Array.length Sys.argv <> 2 then
    failwith "Usage: maze <filename>"
  else
    let filename = Sys.argv.(1) in
    try
      let file = open_in filename in
      dump_file file
    with
    | err -> general_error err
;;


