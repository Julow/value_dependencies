  $ bash test.sh <<EOF
  > let f x = x
  > let y = f 42
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  Test.0 (f test.ml:1): Test.1
  Test.2 (y test.ml:2): Test.0
  

  $ bash test.sh <<EOF
  > let { contents = _ } = ref 42
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  (everything): [intf]Stdlib.208
  

  $ bash test.sh <<EOF
  > let (let*) = Result.bind
  > let x = let* () = Ok () in Ok ()
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  Test.0 (let* test.ml:1): [intf]Stdlib__Result.10
  Test.1 (x test.ml:2): Test.0
  

  $ bash test.sh <<EOF
  > open Result.Syntax
  > let x = let* () = Ok () in Ok ()
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  (everything): Stdlib.Result.Syntax
  Test.0 (x test.ml:2): [intf]Stdlib__Result.26
  

  $ bash test.sh <<EOF
  > module M = Map.Make (String)
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  (everything): Stdlib.Map.Make Stdlib.String
  

  $ bash test.sh <<EOF
  > let f () =
  >   let module M = Map.Make (String) in
  >   M.empty
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  Test.0 (f test.ml:1): [intf]Stdlib__Map.5 Stdlib.String Stdlib.Map.Make
  
