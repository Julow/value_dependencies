open Cmdliner

let args_pkgs =
  let doc = "Library names" in
  Arg.(non_empty & pos_all string [] & info [] ~docv:"LIBS" ~doc)

let libraries_cmd =
  let doc = "Compute the dependencies between libraries." in
  let main pkgs =
    let open Lib in
    let libdeps = Library_deps.init () in
    Library_deps.ancestor_map libdeps ~pkgs
    |> List.iter (fun (pkg, deps) ->
        Printf.printf "%s: %s\n" pkg (String.concat " " deps))
  in
  Cmd.v (Cmd.info "libraries" ~doc) Term.(const main $ args_pkgs)

let values_cmd =
  let doc = "Compute the dependencies between values across several modules." in
  Cmd.v (Cmd.info "values" ~doc) Term.(const Values.main $ args_pkgs)

let archives_cmd =
  let doc = "Compute the dependencies between modules in .cma archives." in
  Cmd.v (Cmd.info "archives" ~doc) Term.(const Archives.main $ args_pkgs)

let analyze_cmd =
  let doc = "Compute the dependencies between libraries, value per value." in
  Cmd.v (Cmd.info "analyze" ~doc) Term.(const Analyze.main $ args_pkgs)

let lookup_cmd =
  let doc = "Whether a value, module or library depend on an other." in
  Cmd.v (Cmd.info "lookup" ~doc) Term.(const Lookup.main $ args_pkgs)

let cmd =
  Cmd.group (Cmd.info "value_deps")
    [ lookup_cmd; analyze_cmd; libraries_cmd; values_cmd; archives_cmd ]

let () = exit (Cmd.eval cmd)
