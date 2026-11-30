(* open Typedtree *)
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

(* let rec pp_address ppf = function *)
(*   | Env.Aident ident -> pp_ident ppf ident *)
(*   | Adot (p, n) -> fprintf ppf "%a.%d" pp_address p n *)

(* type occur = Shape.Sig_component_kind.t * Path.t * Location.t *)

(* type traverse = { *)
(*   mutable occurrences : occur list *)
(* } *)

(* let find_address namespace env path = *)
(*   try *)
(*     match namespace with *)
(*     | Shape.Sig_component_kind.Value -> `Found (Env.find_value_address path env) *)
(*     | Constructor -> `Found (Env.find_constructor_address path env) *)
(*     | Module -> `Found (Env.find_module_address path env) *)
(*     | Class -> `Found (Env.find_class_address path env) *)
(*     | Type | Label | Module_type | Extension_constructor | Class_type -> *)
(*         `Not_needed *)
(*   with Not_found -> *)
(*   match namespace with *)
(*   | Shape.Sig_component_kind.Value -> *)
(*     (match Env.find_value path env with *)
(*      | _ -> `Found_env *)
(*      | exception Not_found -> `Not_found) *)
(*   | _ -> `Not_found *)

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
  let occurrences ~namespace env path lid_loc =
    let pp_result ppf = function
      | Some res -> Shape_reduce.print_result ppf res
      | None -> fprintf ppf "None"
    in
    index_components namespace env lid_loc path ~f:(fun path res ->
        printf "  @[<hv 2>%s %a (%a) result=%a@]@\n"
          (Shape.Sig_component_kind.to_string namespace)
          pp_path path pp_loc lid_loc.Location.loc pp_result res)
  in
  let tast_iter = iter_on_occurrences ~f:occurrences in
  let tast_iter =
    {
      tast_iter with
      structure_item =
        (fun sub stri ->
          printf "enter@\n";
          tast_iter.structure_item sub stri;
          printf "exit@\n");
    }
  in
  iter_on_annots tast_iter cmt.cmt_annots

(* let traverse2 cmt = *)
(*   let pp_result ppf r = Shape_reduce.print_result ppf r in *)
(*   let idx : (Longident.t Location.loc * Shape_reduce.result) list = *)
(*     Cmt_format_540.index_occurrences cmt.cmt_annots *)
(*   in *)
(*   List.iter *)
(*     (fun (lid, red) -> *)
(*       printf "@[<hv 2>%a (%a)@ result=%a@]@\n" pp_longident lid.Location.txt *)
(*         pp_loc lid.loc pp_result red) *)
(*     idx *)

let () =
  match read Sys.argv.(1) with
  | Some _, None -> failwith "Is a .cmi"
  | None, None -> failwith "Bad file"
  | _, Some cmt -> traverse cmt

(* dune exec -- ./test.exe _build/default/.test.eobjs/byte/dune__exe__Cmt_format_540.cmt *)
