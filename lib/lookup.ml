open Deps

let _fpf = Format.fprintf

module P = struct
  type 'a or_all = Part of 'a | All of Deps.approx option
  type lib = string
  type cu = string
  type value = Shape.Uid.t
  type t = lib * (cu * value or_all) or_all

  let compare = Stdlib.compare

  let pp_or_all pp_a ppf = function
    | All _ -> _fpf ppf "*"
    | Part a -> pp_a ppf a

  let pp_dot pp_rhs ppf (lhs, rhs) = _fpf ppf "%s.%a" lhs pp_rhs rhs
  let pp = pp_dot (pp_or_all (pp_dot (pp_or_all Shape.Uid.print)))
end

open P
module PM = Map.Make (P)

type t = P.t list PM.t

let pp ppf t =
  _fpf ppf "@[";
  PM.iter (fun a b -> _fpf ppf "%a -> %a@," P.pp a (pp_list P.pp) b) t;
  _fpf ppf "@]"

module Env = struct
  type t = { p_of_uid : P.t VM.t; p_of_unit : P.t SM.t }

  let empty = { p_of_uid = VM.empty; p_of_unit = SM.empty }
  let find_uid env uid = VM.find_opt uid env.p_of_uid
  let find_unit env unit = SM.find_opt unit env.p_of_unit

  let of_values ~lib ~unit values acc =
    VM.fold
      (fun uid _ acc -> VM.add uid (lib, P.Part (unit, Part uid)) acc)
      values acc

  let of_units ~lib dunits acc =
    let p_of_unit =
      SM.fold
        (fun unit _ acc -> SM.add unit (lib, Part (unit, All None)) acc)
        dunits acc.p_of_unit
    and p_of_uid =
      SM.fold
        (fun unit dunit acc -> of_values ~lib ~unit dunit.values acc)
        dunits acc.p_of_uid
    in
    { p_of_unit; p_of_uid }

  let of_libs dlibs =
    SM.fold (fun lib dlib acc -> of_units ~lib dlib.units acc) dlibs empty
end

let add_unit_dep env unit p acc =
  match Env.find_unit env unit with
  | Some p' -> PM.add_to_list p' p acc
  | None ->
      Format.eprintf "Warning: %a depends on unknown module %S\n" P.pp p unit;
      acc

let add_uid_dep env uid p acc =
  match Env.find_uid env uid with
  | Some p' -> PM.add_to_list p' p acc
  | None ->
      Format.eprintf "Warning: %a depends on unknown value %a\n" P.pp p
        Shape.Uid.print uid;
      acc

let add_dst env p acc = function
  | Dst.Value { uid; _ } -> add_uid_dep env uid p acc
  | Module { path; _ } ->
      List.fold_left
        (fun acc unit -> add_unit_dep env unit p acc)
        acc (Dst.units_of_path path)

let of_value env ~lib ~unit uid dvalue acc =
  let p = (lib, Part (unit, Part uid)) in
  List.fold_left (add_dst env p) acc dvalue.val_deps

let of_values env ~lib ~unit dvalues acc =
  VM.fold (of_value env ~lib ~unit) dvalues acc

let of_unit env ~lib unit (dunit : Deps.cu) acc =
  let acc =
    match dunit.approx with
    | Some approx ->
        let p = (lib, Part (unit, All (Some approx))) in
        List.fold_left
          (fun acc cu_dep -> add_unit_dep env cu_dep p acc)
          acc dunit.cu_deps
    | None -> acc
  in
  let p = (lib, Part (unit, All None)) in
  let acc = List.fold_left (add_dst env p) acc dunit.cu_val_deps in
  of_values env ~lib ~unit dunit.values acc

let of_units env ~lib dunits acc = SM.fold (of_unit env ~lib) dunits acc

let of_lib env lib dlib acc =
  let acc =
    match dlib.approx with
    | Some approx ->
        let p = (lib, All (Some approx)) in
        List.fold_left
          (fun acc lib_dep -> PM.add_to_list (lib_dep, All None) p acc)
          acc dlib.lib_deps
    | None -> acc
  in
  of_units env ~lib dlib.units acc

let of_libs env dlibs acc = SM.fold (of_lib env) dlibs acc
let of_deps dlibs = of_libs (Env.of_libs dlibs) dlibs PM.empty
