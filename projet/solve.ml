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
  grille.(x).(y+1) = ' '

let estLibreO grille x y = 
  grille.(x).(y-1) = ' '
  
let estLibreN grille x y = 
  grille.(x-1).(y) = ' '

let estLibreS grille x y = 
  grille.(x+1).(y) = ' '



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

let rec dfs_solution grille x y =
	match grille.(y).(x) with
	 'E' -> true (* la fin *)
	| ' ' -> 
    grille.(y).(x) <- '.'; (* On marque *)

    (* Check les direcetions possibles à prendre *)
    (* S'il ne peut plus bouger il teste un autre chemin *)
    if estLibreN grille x y && dfs_solution grille x (y - 1) then true
    else if estLibreS grille x y && dfs_solution grille x (y + 1) then true
    else if estLibreE grille x y && dfs_solution grille (x + 1) y then true
    else if estLibreO grille x y && dfs_solution grille (x - 1) y then true

    else begin
      (* Backtrack si pas de chemins trouvé *)
      (* en reaffichant en blanc (espace) la case *)
      grille.(y).(x) <- ' '; 
      false
    end
  | _ -> false (* en cas de mur ou case deja visite *)
