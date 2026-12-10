open Lib

let main libs =
  let libdeps = Library_deps.init () in
  let deps = Combined.analyze_libraries libdeps ~libs in
  Format.printf "%a@\n%!" Deps.pp deps
