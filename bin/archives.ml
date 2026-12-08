open Lib

let traverse_package ~pkg =
  match Library_deps.package_archive ~pkg with
  | None -> Printf.eprintf "Warning: No .cma file for package %S\n" pkg
  | Some fname ->
      let deps = Cma_deps.read ~fname in
      Format.printf "Traversing %s@\n%a@\n" fname Deps.Cma_deps.pp deps

let main pkgs =
  Library_deps.init ();
  let pkgs_deps = Library_deps.ancestor_map ~pkgs in
  List.iter (fun (pkg, _deps) -> traverse_package ~pkg) pkgs_deps
