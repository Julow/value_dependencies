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
  Scope a_274 (a/a.ml:1:0)
    
  Scope b_275 (a/a.ml:2:11)
    value Stdlib_0.+ (a/a.ml:2:11) result=Unresolved: CU Stdlib . "+"[value] 
    value a_274 (a/a.ml:2:11) result=
  Scope c_276 (a/a.ml:6:64)
    
  Scope d_278 (a/a.ml:9:86)
    value Stdlib_0.+ (a/a.ml:9:86) result=Unresolved: CU Stdlib . "+"[value] 
    value a_274 (a/a.ml:9:86) result=
    value N_277.c (a/a.ml:9:86) result=
    value N_277 (a/a.ml:9:86) result=
  Scope e_280 (a/a.ml:12:109)
    value M_279.d (a/a.ml:12:109) result=
    value M_279 (a/a.ml:12:109) result=
  Scope ref_283 (a/a.ml:16:146)
    label r_281._ (a/a.ml:16:146) result=
    value v_284 (a/a.ml:16:146) result=
  Scope r_285 (a/a.ml:18:169)
    label r_281._ (a/a.ml:18:169) result=
    value ref_283 (a/a.ml:18:169) result=
  Scope  (a/a.ml:19:187)
    label r_281._ (a/a.ml:19:187) result=
    value ref_283 (a/a.ml:19:187) result=
  Scope f_286 (a/a.ml:20:209)
    label r_281._ (a/a.ml:20:209) result=
    value ref_283 (a/a.ml:20:209) result=
  Scope g_287 h_288 (a/a.ml:22:232)
    value f_286 (a/a.ml:22:232) result=
  Traversing _build/install/default/lib/test/b/b.cmt
  Scope a_274 (b/b.ml:1:0)
    value A_0.a (b/b.ml:1:0) result=Unresolved: CU A . "a"[value] 
    value A_0 (b/b.ml:1:0) result=Unresolved: CU A 
  Scope d_285 (b/b.ml:2:12)
    value A_0.M.d (b/b.ml:2:12) result=Unresolved:
                                       CU A . "M"[module] . "d"[value] 
    value A_0.M (b/b.ml:2:12) result=Unresolved: CU A . "M"[module] 
    value A_0 (b/b.ml:2:12) result=Unresolved: CU A 
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: No .cmt files for package "findlib"
  Warning: No .cmt files for package "findlib.internal"
