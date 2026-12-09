Files that can't be analysed are reported and the other files are still
traversed.

  $ export OCAMLPATH="$PWD/lib:$OCAMLPATH"
  $ cd lib/test
  $ echo 'let x = 1' > good.ml
  $ ocamlc -bin-annot -c good.ml
  $ echo 'let y = 1 + "a"' > bad.ml
  $ ocamlc -bin-annot -c bad.ml 2> /dev/null
  [2]
  $ cp good.cmi only_cmi.cmt
  $ printf 'Caml1999T000' > other_version.cmt
  $ printf 'Caml' > truncated.cmt
  $ cd ../..

  $ value_deps values test empty
  Unanalysable package "empty": no .cmt files
  Unanalysable $TESTCASE_ROOT/lib/test/truncated.cmt: truncated file
  Unanalysable $TESTCASE_ROOT/lib/test/other_version.cmt: not a .cmt file for this version of OCaml
  Unanalysable $TESTCASE_ROOT/lib/test/only_cmi.cmt: not a .cmt file
  Traversing $TESTCASE_ROOT/lib/test/good.cmt
  Good.0 (x good.ml:1): 
  
  Unanalysable $TESTCASE_ROOT/lib/test/bad.cmt: type-checking failed
