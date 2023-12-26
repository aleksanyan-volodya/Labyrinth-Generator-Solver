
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
