open Typedtree
open Deps

let rec string_of_longident =
  let open Location in
  function
  | Longident.Lident s -> s
  | Ldot (p, s) -> Printf.sprintf "%s.%s" (string_of_longident p.txt) s.txt
  | Lapply (a, b) ->
      Printf.sprintf "%s(%s)"
        (string_of_longident a.txt)
        (string_of_longident b.txt)

let uids_of_value_binding vb =
  List.map
    (fun (_, name_loc, _, uid) -> Src.Value (uid, name_loc))
    (let_bound_idents_full [ vb ])

module Traverse = struct
  type elem = Occur of Dst.t | Scope of Src.t list * elem list
  type t = elem list ref

  let create () : t = ref []
  let add t dst = t := Occur dst :: !t

  let nested t srcs f =
    let parent = !t in
    t := [];
    f ();
    t := Scope (srcs, List.rev !t) :: parent

  let to_deps t =
    let rec loop dsts acc elems =
      List.fold_left
        (fun (dsts, acc) -> function
          | Occur dst -> (dst :: dsts, acc)
          | Scope ([], elems) -> loop dsts acc elems
          | Scope (srcs, elems) ->
              let childs, acc = loop [] acc elems in
              ( dsts,
                List.fold_left (fun acc src -> (src, childs) :: acc) acc srcs ))
        (dsts, acc) elems
    in
    match loop [] [] !t with
    | [], acc -> acc
    | dsts, acc -> (Src.Everything, dsts) :: acc
end

let traverse str =
  let traverse = Traverse.create () in
  let lid_string (lid : Longident.t Location.loc) =
    { lid with Location.txt = string_of_longident lid.txt }
  in
  let iter = Tast_iterator.default_iterator in
  let iter =
    {
      iter with
      expr =
        (fun sub e ->
          (match e.exp_desc with
          | Texp_ident (_, lid, vd) ->
              Traverse.add traverse
                (Dst.Value { uid = vd.val_uid; lid = lid_string lid })
          | _ -> ());
          iter.expr sub e);
      binding_op =
        (fun sub bop ->
          Traverse.add traverse
            (Dst.Value { uid = bop.bop_op_val.val_uid; lid = bop.bop_op_name });
          iter.binding_op sub bop);
      module_expr =
        (fun sub me ->
          (match me.mod_desc with
          | Tmod_ident (path, lid) ->
              Traverse.add traverse (Dst.Module { path; lid = lid_string lid })
          | _ -> ());
          iter.module_expr sub me);
      value_binding =
        (fun sub vb ->
          Traverse.nested traverse (uids_of_value_binding vb) (fun () ->
              iter.value_binding sub vb));
    }
  in
  iter.structure iter str;
  Traverse.to_deps traverse

(** A [.cmt] starts with the magic number of a [.cmi] when the module has no
    [.mli]. *)
let read_structure fname =
  let magic = In_channel.with_open_bin fname Cmt_format.read_magic_number in
  if
    not
      (String.equal magic Config.cmt_magic_number
      || String.equal magic Config.cmi_magic_number)
  then Error "not a .cmt file for this version of OCaml"
  else
    match (Cmt_format.read_cmt fname).cmt_annots with
    | Implementation str -> Ok str
    | Partial_implementation _ -> Error "type-checking failed"
    | Packed _ -> Error "packed module"
    | Interface _ | Partial_interface _ -> Error "not an implementation"

let traverse_cmt ~fname =
  match read_structure fname with
  | Ok str -> Ok (traverse str)
  | Error _ as err -> err
  | exception (Sys_error msg | Failure msg) -> Error msg
  | exception End_of_file -> Error "truncated file"
  | exception Cmt_format.Error (Not_a_typedtree _) -> Error "not a .cmt file"
