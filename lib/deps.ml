let fpf = Format.fprintf

module Src = struct
  type t = Everything | Value of string

  let compare = Stdlib.compare

  let pp ppf = function
    | Everything -> fpf ppf "(everything)"
    | Value name -> fpf ppf "%s" name
end

module Dst = struct
  type t = Global of Shape_reduce.result | Local of string | All_of of t

  let all_of = function All_of _ as t -> t | t -> All_of t

  let rec pp ppf = function
    | Global r -> Shape_reduce.print_result ppf r
    | Local p -> fpf ppf "local(%s)" p
    | All_of p -> fpf ppf "%a.*" pp p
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
