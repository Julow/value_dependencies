open Typedtree
open Vendored_ocaml
open Cmt_format_540
open Format

let pp_loc ppf loc =
  let p = loc.Location.loc_start in
  fprintf ppf "%s:%d:%d" p.pos_fname p.pos_lnum p.pos_bol

(* let pp_longident ppf lid = *)
(*   let pp_sep ppf () = pp_print_string ppf "." in *)
(*   pp_print_list ~pp_sep pp_print_string ppf (Longident.flatten lid) *)

let pp_ident ppf ident = fprintf ppf "%s" (Ident.unique_name ident)

let rec pp_path ppf = function
  | Path.Pident ident -> pp_ident ppf ident
  | Pdot (p, n) -> fprintf ppf "%a.%s" pp_path p n
  | Papply (p, a) -> fprintf ppf "%a(%a)" pp_path p pp_path a
  | Pextra_ty (p, _) -> fprintf ppf "%a._" pp_path p

(** Idents bound by a value binding. Might be [[]]. *)
let idents_of_value_binding vb =
  let idents = ref [] in
  let add id = idents := id :: !idents in
  let iter = Tast_iterator.default_iterator in
  let iter =
    {
      iter with
      pat =
        (fun (type a) sub (pat : a general_pattern) ->
          (match pat.pat_desc with
          | Tpat_var (id, _, _) | Tpat_alias (_, id, _, _, _) -> add id
          | _ -> ());
          iter.pat sub pat);
    }
  in
  iter.pat iter vb.vb_pat;
  !idents

module Traverse = struct
  type elem =
    | Occur of
        Shape.Sig_component_kind.t
        * Path.t
        * Location.t
        * Shape_reduce.result option
    | Scope of Ident.t list * Location.t * elem list

  type t = elem list ref

  let create () : t = ref []
  let add t kind path loc res = t := Occur (kind, path, loc, res) :: !t

  let nested t idents loc f =
    let parent = !t in
    t := [];
    f ();
    t := Scope (idents, loc, List.rev !t) :: parent

  let pp ppf t =
    let rec pp ppf = function
      | Occur (kind, path, loc, res) ->
          fprintf ppf "@[<hv 2>%s %a (%a) result=%a@]"
            (Shape.Sig_component_kind.to_string kind)
            pp_path path pp_loc loc
            (pp_print_option Shape_reduce.print_result)
            res
      | Scope (idents, loc, elems) ->
          fprintf ppf "@[<v 2>@[<hv 4>Scope %a (%a)@]@,%a@]"
            (pp_print_list ~pp_sep:pp_print_space pp_ident)
            idents pp_loc loc (pp_print_list pp) elems
    in
    fprintf ppf "@[<v 0>%a@]@\n" (pp_print_list pp) (List.rev !t)
end

(* From [Cmt_format]. *)
let reduce_and_store ~f ~namespace env _lid path =
  match Env.shape_of_path ~namespace env path with
  | exception Not_found -> f path None
  | { uid = Some (Predef _); _ } -> ()
  | path_shape ->
      let result = Shape_reduce.local_reduce_for_uid env path_shape in
      f path (Some result)

(* From [Cmt_format]. *)
let rec index_components ~f namespace env lid path =
  let module_ = Shape.Sig_component_kind.Module in
  let scraped_path = Path.scrape_extra_ty path in
  match (lid.Location.txt, scraped_path) with
  | Longident.Ldot (lid', _), Path.Pdot (path', _) ->
      reduce_and_store ~f ~namespace env lid path;
      index_components ~f module_ env lid' path'
  | Longident.Lapply (lid', lid''), Path.Papply (path', path'') ->
      index_components ~f module_ env lid'' path'';
      index_components ~f module_ env lid' path'
  | Longident.Lident _, _ -> reduce_and_store ~f ~namespace env lid path
  | _, _ -> ()

let traverse cmt =
  let traverse = Traverse.create () in
  let occurrences ~namespace env path lid_loc =
    index_components namespace env lid_loc path ~f:(fun path res ->
        Traverse.add traverse namespace path lid_loc.Location.loc res)
  in
  let iter = iter_on_occurrences ~f:occurrences in
  let iter =
    {
      iter with
      (* structure_item = *)
      (*   (fun sub stri -> *)
      (*     Traverse.nested traverse [] stri.str_loc (fun () -> *)
      (*         iter.structure_item sub stri)); *)
      value_binding =
        (fun sub vb ->
          Traverse.nested traverse (idents_of_value_binding vb) vb.vb_loc
            (fun () -> iter.value_binding sub vb));
    }
  in
  iter_on_annots iter cmt.cmt_annots;
  Format.printf "%a" Traverse.pp traverse

let traverse_cmt ~fname =
  match read fname with
  | Some _, None -> failwith "Is a .cmi"
  | None, None -> failwith "Bad file"
  | _, Some cmt -> traverse cmt
