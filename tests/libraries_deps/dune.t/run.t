  $ dune build @install

  $ find _build/install -type d
  _build/install
  _build/install/default
  _build/install/default/lib
  _build/install/default/lib/test
  _build/install/default/lib/test/b
  _build/install/default/lib/test/a

  $ library_deps test.b
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  findlib: findlib.internal
  findlib.internal: 
  test.a: findlib
  test.b: test.a

  $ library_deps test.a
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  findlib: findlib.internal
  findlib.internal: 
  test.a: findlib
