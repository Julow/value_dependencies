(** Value bindings in a module and their dependencies. *)

type t = (Deps.Src.t * Deps.Dst.t list) list

val traverse_cmt : fname:string -> t
(** @raise Failure if the cmt file couldn't be read. *)

val pp : Format.formatter -> t -> unit
