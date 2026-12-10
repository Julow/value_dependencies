open Deps

module Cmt_lookup : sig
  type t

  val of_library : Library_deps.t -> lib:string -> t
  val find : t -> unit:string -> string option
end = struct
  type t = string SM.t
  (** Capitalized unit name -> path. *)

  let unit_name_of_path p =
    String.capitalize_ascii (Filename.remove_extension (Filename.basename p))

  let of_dir ~dir =
    Fs_utils.scan_dir
      (fun acc path ->
        if String.ends_with ~suffix:".cmt" path then
          SM.add (unit_name_of_path path) path acc
        else acc)
      SM.empty dir

  let of_library libdeps ~lib =
    let dir = Library_deps.package_directory libdeps ~pkg:lib in
    of_dir ~dir

  let find t ~unit = SM.find_opt unit t
end

let archive_of_package libdeps ~pkg =
  match Library_deps.package_archive libdeps ~pkg with
  | None ->
      Printf.eprintf "Warning: No .cma file for package %S\n%!" pkg;
      None
  | Some fname -> Some (Cma_deps.read ~fname)

(** @raise Failure *)
let analyze_cmt fname =
  List.fold_left
    (fun (values, cu_deps) (src, val_deps) ->
      match src with
      | Src.Everything -> (values, val_deps @ cu_deps)
      | Value (uid, loc) -> (VM.add uid { loc; val_deps } values, cu_deps))
    (VM.empty, [])
    (Value_deps.traverse_cmt ~fname)

let analyze_units pkg_cmts units =
  List.fold_left
    (fun units (name, cu_deps) ->
      let (values, cu_val_deps), approx =
        let empty = (VM.empty, []) in
        match Cmt_lookup.find pkg_cmts ~unit:name with
        | Some cmt -> (
            try (analyze_cmt cmt, None)
            with Failure msg -> (empty, Some (Cmt_failed msg)))
        | None ->
            Printf.eprintf "Warning: No cmt for module %s\n%!" name;
            (empty, Some No_cmt)
      in
      SM.add name { cu_deps; values; cu_val_deps; approx } units)
    SM.empty units

let analyze_stdlib libdeps acc =
  let stdlib_path = Library_deps.stdlib_path libdeps in
  let units = Cma_deps.read ~fname:(stdlib_path ^ "/stdlib.cma") in
  let units =
    (* Don't read the stdlib's cmts before they are huge and contain a lot of
       uids that don't resolve. *)
    List.fold_left
      (fun units (name, cu_deps) ->
        SM.add name
          { cu_deps; values = VM.empty; cu_val_deps = []; approx = Some No_cmt }
          units)
      SM.empty units
  in
  SM.add "stdlib" { lib_deps = []; units; approx = None } acc

let analyze_libraries libdeps ~libs =
  List.fold_left
    (fun libs (name, lib_deps) ->
      let units, approx =
        match archive_of_package libdeps ~pkg:name with
        | Some cma_deps ->
            let pkg_cmts = Cmt_lookup.of_library libdeps ~lib:name in
            (analyze_units pkg_cmts cma_deps, None)
        | None -> (SM.empty, Some No_cma)
      in
      SM.add name { lib_deps; units; approx } libs)
    (analyze_stdlib libdeps SM.empty)
    (Library_deps.ancestor_map libdeps ~pkgs:libs)
