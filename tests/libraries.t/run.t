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
  b_275: local(a_274) Unresolved: CU Stdlib . "+"[value] 
  d_278: local(N_277) local(N_277).* local(a_274) Unresolved:
                                                  CU Stdlib . "+"[value] 
  e_280: local(M_279) local(M_279).*
  f_286: local(ref_283) local(r_281)
  g_287: local(f_286)
  h_288: local(f_286)
  r_285: local(ref_283) local(r_281)
  ref_283: local(v_284) local(r_281)
  
  Traversing _build/install/default/lib/test/b/b.cmt
  a_274: Unresolved: CU A  Unresolved: CU A . "a"[value] 
  d_285: Unresolved: CU A  Unresolved: CU A . "M"[module]  Unresolved:
                                                           CU A . "M"[module] .
                                                           "d"[value] 
  
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: No .cmt files for package "findlib"
  Warning: No .cmt files for package "findlib.internal"
