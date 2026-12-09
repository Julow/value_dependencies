  $ dune build @install

  $ find _build/install -type d
  _build/install
  _build/install/default
  _build/install/default/lib
  _build/install/default/lib/test
  _build/install/default/lib/test/c
  _build/install/default/lib/test/a
  _build/install/default/lib/test/b

  $ value_deps libraries test.b
  findlib: findlib.internal
  findlib.internal: 
  test.a: findlib
  test.b: test.a test.c
  test.c: 
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ value_deps libraries test.a
  findlib: findlib.internal
  findlib.internal: 
  test.a: findlib
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ value_deps values test.b
  Unanalysable package "findlib": no .cmt files
  Unanalysable package "findlib.internal": no .cmt files
  Traversing _build/install/default/lib/test/a/a.cmt
  (everything): A.9 M Stdlib.Map.Make Stdlib.String
  A.0 (a a/a.ml:1): 
  A.1 (b a/a.ml:2): A.0 [intf]Stdlib.46
  A.2 (c a/a.ml:6): 
  A.4 (d a/a.ml:9): A.2 A.0 [intf]Stdlib.46
  A.6 (e a/a.ml:12): A.4
  A.9 (ref a/a.ml:16): A.10
  A.11 (r a/a.ml:18): A.9
  A.12 (f a/a.ml:20): A.9
  A.14 (h a/a.ml:22): A.12
  A.13 (g a/a.ml:22): A.12
  
  Traversing _build/install/default/lib/test/b/b.cmt
  (everything): A.M A
  B.0 (a b/b.ml:1): A.0
  B.1 (d b/b.ml:2): A.4
  B.3 (g b/b.ml:8): A.1
  B.4 (e b/b.ml:10): A.4 A.M
  B.5 (x b/b.ml:12): [intf]C.0
  
  Traversing _build/install/default/lib/test/c/c.cmt
  C.0 (x c/c.ml:1): 
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
