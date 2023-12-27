

(* 
* print <file.laby> 
* et renvoie le laby obtenu

* À optimiser : faire du recursif terminal
*)
let read_and_print (filename : string) : string list =
  try
    let file = open_in filename in (* On essaie d'ouvrir le fichier *)
    let rec loop acc =
      try
        let line = input_line file in
          Printf.printf "%s\n" line; (* On affiche la ligne d'abord *)
          loop (line :: acc)         (* Puis on stock dans la liste  *)
      with
        End_of_file -> 
          close_in file; 
          List.rev acc (* accumulé à l'envers *)
      in
        loop []
  with 
    err -> general_error err
;;
