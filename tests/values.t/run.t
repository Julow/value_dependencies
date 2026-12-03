  $ ocamlc -bin-annot test.ml

  $ value_deps values test.cmt
  enter
  exit
  enter
    value Stdlib_0.+ (test.ml:2:11) result=Unresolved: CU Stdlib . "+"[value] 
    value a_274 (test.ml:2:11) result=None
  exit
  enter
  enter
  enter
  exit
  exit
  enter
    value Stdlib_0.+ (test.ml:9:86) result=Unresolved: CU Stdlib . "+"[value] 
    value a_274 (test.ml:9:86) result=None
    value N_277.c (test.ml:9:86) result=None
    value N_277 (test.ml:9:86) result=None
  exit
  exit
  enter
    value M_279.d (test.ml:12:109) result=None
    value M_279 (test.ml:12:109) result=None
  exit
