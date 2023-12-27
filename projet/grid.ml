(* renvoie l'erreur @err *)
let general_error err =
  failwith (Printexc.to_string err)
;;