let fpf = Format.fprintf

let pp_loc ppf loc =
  let p = loc.Location.loc_start in
  fpf ppf "%s:%d" p.Lexing.pos_fname p.pos_lnum

module Src = struct
  type t = Everything | Value of Shape.Uid.t * string Location.loc

  let compare = Stdlib.compare

  let pp ppf = function
    | Everything -> fpf ppf "(everything)"
    | Value (uid, nl) ->
        fpf ppf "%a (%s %a)" Shape.Uid.print uid nl.txt pp_loc nl.loc
end

module Dst = struct
  type t =
    | Value of { uid : Shape.Uid.t; lid : string Location.loc }
    | Module of { path : Path.t; lid : string Location.loc }

  let pp ppf = function
    | Value { uid; _ } -> Shape.Uid.print ppf uid
    | Module { path; _ } -> fpf ppf "%s" (Path.name path)
end

module Cmt_deps = struct
  type t = (Src.t * Dst.t list) list

  let pp ppf t =
    let pp_dsts =
      let pp_sep ppf () = fpf ppf " " in
      Format.pp_print_list ~pp_sep Dst.pp
    in
    List.iter (fun (src, dsts) -> fpf ppf "%a: %a@\n" Src.pp src pp_dsts dsts) t
end
