open Lib

let main libs =
  let libdeps = Library_deps.init () in
  let deps = Combined.analyze_libraries libdeps ~libs in
  let revdeps = Lookup.of_deps deps in
  Format.printf "%a@\n%!" Lookup.pp revdeps
