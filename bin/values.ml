open Lib

let package_cmts ~pkg =
  let dir = Library_deps.package_directory ~pkg in
  Fs_utils.scan_dir
    (fun acc path ->
      if String.ends_with ~suffix:".cmt" path then path :: acc else acc)
    [] dir

let traverse_package ~pkg =
  match package_cmts ~pkg with
  | [] -> Printf.eprintf "Warning: No .cmt files for package %S\n" pkg
  | cmts ->
      List.iter
        (fun fname ->
          Format.printf "Traversing %s@\n%a@\n" fname Deps.Cmt_deps.pp
            (Value_deps.traverse_cmt ~fname))
        cmts

let main pkgs =
  Library_deps.init ();
  let pkgs_deps = Library_deps.ancestor_map ~pkgs in
  List.iter (fun (pkg, _deps) -> traverse_package ~pkg) pkgs_deps
