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


let list_to_arrayOfStrings file_in =
  Array.of_list (read_file_listOfStrings file_in)
;;

