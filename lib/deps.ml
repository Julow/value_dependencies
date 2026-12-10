let fpf = Format.fprintf

let pp_loc ppf loc =
  let p = loc.Location.loc_start in
  fpf ppf "%s:%d" p.Lexing.pos_fname p.pos_lnum

let pp_string_loc ppf lid = fpf ppf "%S %a" lid.Location.txt pp_loc lid.loc

let pp_list pp_a ppf l =
  let pp_sep ppf () = fpf ppf " " in
  Format.pp_print_list ~pp_sep pp_a ppf l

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
  (** Value bindings in a module and their dependencies. *)

  type t = (Src.t * Dst.t list) list

  let pp ppf t =
    List.iter
      (fun (src, dsts) -> fpf ppf "%a: %a@\n" Src.pp src (pp_list Dst.pp) dsts)
      t
end

module Cma_deps = struct
  (** Modules in a library and their dependencies. *)

  type t = (string * string list) list

  let pp ppf t =
    List.iter
      (fun (unit, imports) ->
        fpf ppf "%s: %a@\n" unit (pp_list Format.pp_print_string) imports)
      t
end

type approx = No_cma | No_cmt | Cmt_failed of string
[@@deriving show { with_path = false }]

module SM = Map.Make (String)
module VM = Shape.Uid.Map

let pp_sm pp_v ppf m =
  fpf ppf "@[<v 0>";
  SM.iter (fun k v -> fpf ppf "@[<hv 2>%s:@ %a@]@," k pp_v v) m;
  fpf ppf "@]"

type value = {
  loc : string Location.loc; [@printer pp_string_loc]
  val_deps : Dst.t list;
}
[@@deriving show { with_path = false }]

type cu = {
  cu_deps : string list;
  values : value VM.t; [@polyprinter VM.print]
  cu_val_deps : Dst.t list;
  approx : approx option;
}
[@@deriving show { with_path = false }]

type lib = {
  lib_deps : string list;
  units : cu SM.t; [@polyprinter pp_sm]
  approx : approx option;
}
[@@deriving show { with_path = false }]

type t = (lib SM.t[@polyprinter pp_sm]) [@@deriving show]
