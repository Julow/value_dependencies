open Lib
open Cmdliner

let libraries_cmd =
  let doc = "Compute the dependencies between libraries." in
  let pkgs =
    let doc = "Library names" in
    Arg.(non_empty & pos_all string [] & info [] ~docv:"LIBS" ~doc)
  in
  let main pkgs =
    Library_deps.init ();
    Library_deps.ancestor_map ~pkgs
    |> List.iter (fun (pkg, deps) ->
        Printf.printf "%s: %s\n" pkg (String.concat " " deps))
  in
  Cmd.v (Cmd.info "libraries" ~doc) Term.(const main $ pkgs)

let values_cmd =
  let doc = "Compute the dependencies between values across several modules." in
  let cmt =
    let doc = "$(b,.cmt) file" in
    Arg.(required & pos 0 (some file) None & info [] ~docv:"FILE.cmt" ~doc)
  in
  let main fname = Value_deps.traverse_cmt ~fname in
  Cmd.v (Cmd.info "values" ~doc) Term.(const main $ cmt)

let cmd = Cmd.group (Cmd.info "value_deps") [ libraries_cmd; values_cmd ]
let () = exit (Cmd.eval cmd)
