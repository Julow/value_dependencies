open Typedtree
open Vendored_ocaml
open Cmt_format_540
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
  let uids = ref [] in
  let iter = Tast_iterator.default_iterator in
  let iter =
    {
      iter with
      pat =
        (fun (type a) sub (pat : a general_pattern) ->
          let () =
            match pat.pat_desc with
            | Tpat_var (_, _, uid) | Tpat_alias (_, _, _, uid, _) ->
                uids := uid :: !uids
            | _ -> ()
          in
          iter.pat sub pat);
    }
  in
  iter.pat iter vb.vb_pat;
  !uids

module Traverse = struct
  type elem =
    | Occur of Dst.t
    | Scope of Shape.Uid.t list * Location.t * elem list

  type t = elem list ref

  let create () : t = ref []
  let add t dst = t := Occur dst :: !t

  let nested t uids loc f =
    let parent = !t in
    t := [];
    f ();
    t := Scope (uids, loc, List.rev !t) :: parent

  let to_deps t =
    let rec loop dsts acc elems =
      List.fold_left
        (fun (dsts, acc) -> function
          | Occur dst -> (dst :: dsts, acc)
          | Scope ([], _, elems) ->
            loop dsts acc elems
          | Scope (((_::_) as uids), loc, elems) ->
            let childs, acc = loop [] acc elems in
              ( dsts,
                List.fold_left
                  (fun acc uid -> (Src.Value (uid, loc), childs) :: acc)
                  acc uids ))
        (dsts, acc) elems
    in
    match loop [] [] !t with
    | [], acc -> acc
    | dsts, acc -> (Src.Everything, dsts) :: acc
end

let traverse cmt =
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
      (* Reached by every module occurrence: [module A = B], [B(C)],
         [open B], [let open B in], [include B]. *)
      module_expr =
        (fun sub me ->
          (match me.mod_desc with
          | Tmod_ident (path, lid) ->
              Traverse.add traverse (Dst.Module { path; lid = lid_string lid })
          | _ -> ());
          iter.module_expr sub me);
      value_binding =
        (fun sub vb ->
          Traverse.nested traverse (uids_of_value_binding vb) vb.vb_loc
            (fun () -> iter.value_binding sub vb));
    }
  in
  iter_on_annots iter cmt.cmt_annots;
  Traverse.to_deps traverse

let traverse_cmt ~fname =
  match read fname with
  | Some _, None -> failwith "Is a .cmi"
  | None, None -> failwith "Bad file"
  | _, Some cmt -> traverse cmt
