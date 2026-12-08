  $ bash test.sh <<EOF
  > let f x = x
  > let y = f 42
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  Test.0 (test.ml:1): Test.1
  Test.2 (test.ml:2): Test.0
  

  $ bash test.sh <<EOF
  > let { contents = _ } = ref 42
  > EOF
  Traversing $TESTCASE_ROOT/lib/test/test.cmt
  (everything): [intf]Stdlib.208
  
