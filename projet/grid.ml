let general_error err =
  failwith (Printexc.to_string err)
;;

let rec print_in_channel file_in =
  try
      Printf.printf "%s\n" (input_line file_in); 
      (* lit la premiere ligne à chaque appel *)
      print_in_channel file_in
  with
    End_of_file -> 
      close_in file_in
  | err -> 
      close_in file_in; 
      general_error err
;;



let read_file_listOfStrings file_in =
  let rec loop acc =
  try
    let line = input_line file_in in
    loop (line :: acc)
  with
    End_of_file -> 
      close_in file_in; 
      List.rev acc (* accumulé à l'envers *)
  in
  loop []
;;


let print_with_filename filename =
  try
    let file_in = open_in filename in
    print_in_channel file_in
  with
    err -> general_error err
;;


let read_file_to_2D_array file_in =
  let rec loop acc =
    try
      let line = input_line file_in in
      let char_array = Array.init (String.length line) (String.get line) in
      loop (char_array :: acc)
    with End_of_file ->
      close_in file_in;
      Array.of_list (List.rev acc)
  in
  loop []
;;

let affiche_2D_array array = 
   Array.iter (fun arr -> Array.iter (fun c -> Printf.printf "%c " c) arr; Printf.printf "\n" ) array; Printf.printf "\n"
;;
