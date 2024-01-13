let coordsS grille = 
	let height = Array.length grille in
	let width = Array.length grille.(0) in
	let rec loop i j x y =
		if i >= height then (x,y)
		else if j >= width then loop (i+1) 0 x y
		else
			match grille.(i).(j) with
				| 'S' -> loop i (j+1) i j
				| _ -> loop i (j+1) x y
	in
	loop 0 0 (-1) (-1)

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


(* J'ai fais 2 version, la première a un peu plus de lignes mais ne modifie pas le S (en ne le remplaceant pas par un .) *)
(* La deuxieme version a moins de lignes mais modifie le S et le transforme en . *)
(* Je sais pas laquelle tu penses que c'est mieux *)

(* Version qui ne modifie pas le S *)
let rec dfs_solution grille x y =
		match grille.(x).(y) with
		 'E' -> true (* la fin *)
		| ' ' -> 
		grille.(x).(y) <- '.'; (* On marque *)

		(* Check les directions possibles à prendre *)
		(* S'il ne peut plus bouger il teste un autre chemin *)
		if estLibreN grille x y && dfs_solution grille (x-2) y then true
		else if estLibreS grille x y && dfs_solution grille (x+2) y then true
		else if estLibreE grille x y && dfs_solution grille x (y+2) then true
		else if estLibreO grille x y && dfs_solution grille x (y-2) then true

		else begin
		  (* Backtrack si pas de chemins trouvé *)
		  (* en reaffichant en blanc (espace) la case *)
		  grille.(x).(y) <- ' '; 
		  false
		end
	  | 'S' -> (* On ne modifie pas S *)
		if estLibreN grille x y && dfs_solution grille (x-2) y then true
		else if estLibreS grille x y && dfs_solution grille (x+2) y then true
		else if estLibreE grille x y && dfs_solution grille x (y+2) then true
		else if estLibreO grille x y && dfs_solution grille x (y-2) then true

		else begin
		  (* En cas de Backtrack on ne modifie pas S *)
		  false 
		 end
	  | _ -> false (* en cas de mur ou case deja visite *)


(* Version qui modifie le S *)
(* 	  
let rec dfs_solution grille x y =
		match grille.(x).(y) with
		 'E' -> true (* la fin *)
		| ' ' | 'S' -> 
		grille.(x).(y) <- '.'; (* On marque *)

		(* Check les directions possibles à prendre *)
		(* S'il ne peut plus bouger il teste un autre chemin *)
		if estLibreN grille x y && dfs_solution grille (x-2) y then true
		else if estLibreS grille x y && dfs_solution grille (x+2) y then true
		else if estLibreE grille x y && dfs_solution grille x (y+2) then true
		else if estLibreO grille x y && dfs_solution grille x (y-2) then true

		else begin
		  (* Backtrack si pas de chemins trouvé *)
		  (* en reaffichant en blanc (espace) la case *)
		  grille.(x).(y) <- ' '; 
		  false
		end
	  | _ -> false (* en cas de mur ou case deja visite *) 
*)

(* J'ai utilisé des fonctions de grid.ml, jsp si ça marche comme ça *)
let dfs_solve grille =
	if Grid.est_lab grille then begin
		let startX, startY = coordsS grille in
		if dfs_solution grille startX startY then 
			Grid.affiche_array_2D grille 
		else
			failwith "Solution non trouvée"
	end else failwith "La grille n'est pas un labyrinthe"
