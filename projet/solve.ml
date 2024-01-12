let coordsS grille =
  let n = Array.length grille in
  let rec loop i =
	  if i >= n then (-1, -1)
	  else
		  let ligne = grille.(i) in
		  let m = Array.length ligne in
		  let rec loop2 j =
			  if j >= m then loop (i+1)
			  else if (ligne.(j) = 'S') then (i, j)
			  else loop2 (j+1)
		  in
		  loop2 0
  in
  loop 0
;;

let estLibreE grille x y =
  if grille.(x).(y+1) = ' ' then true else false

let estLibreO grille x y = 
  if grille.(x).(y-1) = ' ' then true else false
  
let estLibreN grille x y = 
  if grille.(x-1).(y) = ' ' then true else false

let estLibreS grille x y = 
  if grille.(x+1).(y) = ' ' then true else false



let voisinsLibres grille x y = (* Marche? *)
	
	let height = Array.length grille - 1 in
	let length = Array.length grille.(0) - 1 in
	
	if ( x = 0 && y = 0 ) then (* Top left corner *) 
		estLibreE grille x y || estLibreS grille x y
	else if (x = 0 && y = length) then (* Top right corner *) 
		estLibreO grille x y || estLibreS grille x y
	else if (x = height && y = 0) then (* Bottom left corner *) 
		estLibreN grille x y || estLibreE grille x y
	else if (x = height && y = length) then  (* Bottom right corner *) 
		estLibreO grille x y || estLibreN grille x y
	else if (x = 0) then (* Bord de haut *)
		estLibreO grille x y || estLibreE grille x y || estLibreS grille x y
	else if (x = height) then (* Bord de bas *)
		estLibreO grille x y || estLibreE grille x y || estLibreN grille x y
	else if (y = 0) then (* Bord de gauche *)
		estLibreN grille x y || estLibreS grille x y || estLibreE grille x y
	else if (y = length) then (* Bord de droite *)
		estLibreN grille x y || estLibreS grille x y || estLibreO grille x y
	else (* Dans aucun bord *)
		estLibreN grille x y || estLibreS grille x y || estLibreO grille x y || estLibreE grille x y
;;

(* let avance grille x y =  *)

