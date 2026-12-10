open Lib

let main libs =
  let libdeps = Library_deps.init () in
  let deps = Combined.analyze_libraries libdeps ~libs in
  (* Don't print the stdlib because it's too big. *)
  Format.printf "%a@\n%!" Deps.pp (Deps.SM.remove "stdlib" deps)
