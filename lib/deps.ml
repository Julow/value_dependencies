let fpf = Format.fprintf

module Src = struct
  type t = Everything | Value of Shape.Uid.t

  let compare = Stdlib.compare

  let pp ppf = function
    | Everything -> fpf ppf "(everything)"
    | Value uid -> Shape.Uid.print ppf uid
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
