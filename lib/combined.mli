val analyze_libraries : Library_deps.t -> libs:string list -> Deps.t
(** Analyze the dependency graph of the findlib libraries [libs] with the best
    precision possible. Reads [.cma] and [.cmt] files. *)
