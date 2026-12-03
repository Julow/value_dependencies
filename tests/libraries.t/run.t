  $ dune build @install

  $ find _build/install -type d
  _build/install
  _build/install/default
  _build/install/default/lib
  _build/install/default/lib/test
  _build/install/default/lib/test/b
  _build/install/default/lib/test/a

  $ value_deps libraries test.b
  findlib: findlib.internal
  findlib.internal: 
  test.a: findlib
  test.b: test.a
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ value_deps libraries test.a
  findlib: findlib.internal
  findlib.internal: 
  test.a: findlib
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.

  $ value_deps values test.b
  Traversing _build/install/default/lib/test/a/a.cmt
  enter
  exit
  enter
    value Stdlib_0.+ (a/a.ml:2:11) result=Unresolved: CU Stdlib . "+"[value] 
    value a_274 (a/a.ml:2:11) result=None
  exit
  enter
  enter
  enter
  exit
  exit
  enter
    value Stdlib_0.+ (a/a.ml:9:86) result=Unresolved: CU Stdlib . "+"[value] 
    value a_274 (a/a.ml:9:86) result=None
    value N_277.c (a/a.ml:9:86) result=None
    value N_277 (a/a.ml:9:86) result=None
  exit
  exit
  enter
    value M_279.d (a/a.ml:12:109) result=None
    value M_279 (a/a.ml:12:109) result=None
  exit
  Traversing _build/install/default/lib/test/b/b.cmt
  enter
    value A_0.a (b/b.ml:1:0) result=Unresolved: CU A . "a"[value] 
    value A_0 (b/b.ml:1:0) result=Unresolved: CU A 
  exit
  enter
    value A_0.M.d (b/b.ml:2:12) result=Unresolved:
                                       CU A . "M"[module] . "d"[value] 
    value A_0.M (b/b.ml:2:12) result=Unresolved: CU A . "M"[module] 
    value A_0 (b/b.ml:2:12) result=Unresolved: CU A 
  exit
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: No .cmt files for package "findlib"
  Warning: No .cmt files for package "findlib.internal"
