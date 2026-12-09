val traverse_cmt : fname:string -> (Deps.Cmt_deps.t, string) result
(** [Error] if the file can't be analysed: it can't be read, it was produced by
    another version of OCaml or it isn't a complete implementation. *)
