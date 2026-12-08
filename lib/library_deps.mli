(** Use findlib to compute dependencies between OCaml libraries. *)

val init : unit -> unit
(** Must be called before any other function in this module. *)

val ancestor_map : pkgs:string list -> (string * string list) list
(** Return the specified pkgs and all the transitive dependencies, with the
    direct dependency of each. *)

val package_directory : pkg:string -> string
(** Absolute path. *)

val package_archive : pkg:string -> string option
(** Absolute path of the [.cma] file of a package. *)
