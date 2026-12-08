(** Extract the list of modules in a [.cma] file and their dependencies. *)

val read : fname:string -> Deps.Cma_deps.t
(** @raise Failure If the [.cma] couldn't be read. *)
