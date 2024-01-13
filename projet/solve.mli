(* Renvoie les coords de S sur une grille *)
val coordsS : char array array -> int * int

(* Renvoie true si le Est est libre *)
val estLibreE : char array array -> int -> int -> bool

(* Renvoie true si le Ouest est libre *)
val estLibreO : char array array -> int -> int -> bool

(* Renvoie true si le Nord est libre *)
val estLibreN : char array array -> int -> int -> bool

(* Renvoie true si le Sud est libre *)
val estLibreS : char array array -> int -> int -> bool

(* Je sais pas si c'est necessaire, ou on peut faire tout dans une fonction avance pour plus optimal *)
(* Au moins on peut utiliser la structure du code lorsque l'algorithme est dans les côtés *)
(* Renvoie true si la case actuel a une case voisine libre *)
val voisinsLibres : char array array -> int -> int -> bool

(* Renvoie une autre grille où l'algorithme a avancé *)
(* val avance : char array array -> int -> int -> char array array *)

(* algo utilsant le backtracking pour trouvé le chemin *)
(* il renvoie vrai si trouvé (il y a toujours une solution donc toujours vrai) *)
val dfs_solution : char array array -> int -> int -> bool