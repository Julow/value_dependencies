  $ dune build @install

  $ find _build/install -type d
  _build/install
  _build/install/default
  _build/install/default/lib
  _build/install/default/lib/test
  _build/install/default/lib/test/c
  _build/install/default/lib/test/a
  _build/install/default/lib/test/b

  $ value_deps analyze test.b
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: No .cma file for package "findlib"
  Warning: No cmt for module Fl_compat
  Warning: No cmt for module Fl_split
  Warning: No cmt for module Findlib_config
  Warning: No cmt for module Fl_metatoken
  Warning: No cmt for module Fl_meta
  Warning: No cmt for module Fl_metascanner
  Warning: No cmt for module Fl_topo
  Warning: No cmt for module Fl_package_base
  Warning: No cmt for module Findlib
  Warning: No cmt for module Fl_args
  Warning: No cmt for module Fl_lint
  findlib:
    { lib_deps = ["findlib.internal"]; units = ; approx = (Some No_cma) }
  findlib.internal:
    { lib_deps = [];
      units =
      Findlib:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Set";
            "Stdlib__Seq"; "Stdlib__List"; "Stdlib__Lexing"; "Stdlib__Lazy";
            "Stdlib__Filename"; "Stdlib__Either"; "Stdlib__Buffer";
            "Stdlib__Array"; "Stdlib"; "Fl_split"; "Fl_package_base";
            "Fl_metatoken"; "Fl_metascanner"; "Fl_compat"; "Findlib_config";
            "Findlib"; "CamlinternalLazy"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Findlib_config:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Seq";
            "Stdlib__List"; "Stdlib__Lazy"; "Stdlib__Filename";
            "Stdlib__Either"; "Stdlib__Buffer"; "Stdlib"; "Fl_split";
            "Fl_compat"; "Findlib_config"; "CamlinternalLazy";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_args:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__List";
            "Stdlib__Hashtbl"; "Stdlib__Either"; "Stdlib__Array";
            "Stdlib__Arg"; "Stdlib"; "Fl_args"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_compat:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Seq";
            "Stdlib__List"; "Stdlib__Either"; "Stdlib"; "Fl_compat";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_lint:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Set"; "Stdlib__Seq"; "Stdlib__Printf";
            "Stdlib__Map"; "Stdlib__List"; "Stdlib__Lexing"; "Stdlib__Either";
            "Stdlib__Buffer"; "Stdlib"; "Fl_metatoken"; "Fl_metascanner";
            "Fl_lint"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_meta:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Lexing";
            "Stdlib__Either"; "Stdlib__Buffer"; "Stdlib"; "Fl_metatoken";
            "Fl_meta"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_metascanner:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Printf";
            "Stdlib__List"; "Stdlib__Lexing"; "Stdlib__Either";
            "Stdlib__Buffer"; "Stdlib"; "Fl_metatoken"; "Fl_metascanner";
            "Fl_meta"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_metatoken:
        { cu_deps = ["Stdlib"; "Fl_metatoken"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_package_base:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Set";
            "Stdlib__Seq"; "Stdlib__Printf"; "Stdlib__List"; "Stdlib__Lexing";
            "Stdlib__Hashtbl"; "Stdlib__Filename"; "Stdlib__Either";
            "Stdlib__Buffer"; "Stdlib__Array"; "Stdlib"; "Fl_topo"; "Fl_split";
            "Fl_package_base"; "Fl_metatoken"; "Fl_metascanner";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_split:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Seq";
            "Stdlib__Either"; "Stdlib__Buffer"; "Stdlib"; "Fl_split";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_topo:
        { cu_deps =
          ["Stdlib__Seq"; "Stdlib__List"; "Stdlib__Either"; "Stdlib";
            "Fl_topo"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      ; approx = None }
  test.a:
    { lib_deps = ["findlib"];
      units =
      A:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Map";
            "Stdlib__Either"; "Stdlib"; "CamlinternalFormatBasics"; "A"];
          values =
          { (A.0 { loc = "a" a/a.ml:1; val_deps = [] })
           (A.1 { loc = "b" a/a.ml:2; val_deps = [A.0; [intf]Stdlib.46] })
           (A.2 { loc = "c" a/a.ml:6; val_deps = [] })
           (A.4 { loc = "d" a/a.ml:9; val_deps = [A.2; A.0; [intf]Stdlib.46] })
           (A.6 { loc = "e" a/a.ml:12; val_deps = [A.4] })
           (A.9 { loc = "ref" a/a.ml:16; val_deps = [A.10] })
           (A.11 { loc = "r" a/a.ml:18; val_deps = [A.9] })
           (A.12 { loc = "f" a/a.ml:20; val_deps = [A.9] })
           (A.13 { loc = "g" a/a.ml:22; val_deps = [A.12] })
           (A.14 { loc = "h" a/a.ml:22; val_deps = [A.12] }) };
          cu_val_deps = [A.9; M; Stdlib.Map.Make; Stdlib.String]; approx = None
          }
      ; approx = None }
  test.b:
    { lib_deps = ["test.a"; "test.c"];
      units =
      B:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Map";
            "Stdlib__Either"; "Stdlib"; "CamlinternalFormatBasics"; "C"; "B";
            "A"];
          values =
          { (B.0 { loc = "a" b/b.ml:1; val_deps = [A.0] })
           (B.1 { loc = "d" b/b.ml:2; val_deps = [A.4] })
           (B.3 { loc = "g" b/b.ml:8; val_deps = [A.1] })
           (B.4 { loc = "e" b/b.ml:10; val_deps = [A.4; A.M] })
           (B.5 { loc = "x" b/b.ml:12; val_deps = [[intf]C.0] }) };
          cu_val_deps = [A.M; A]; approx = None }
      ; approx = None }
  test.c:
    { lib_deps = [];
      units =
      C:
        { cu_deps = ["Stdlib"; "CamlinternalFormatBasics"; "C"];
          values = { (C.0 { loc = "x" c/c.ml:1; val_deps = [] }) };
          cu_val_deps = []; approx = None }
      ; approx = None }
  

  $ value_deps analyze test.a
  Using local libraries in _build/install/default/lib. Update with 'dune build @install'.
  Warning: No .cma file for package "findlib"
  Warning: No cmt for module Fl_compat
  Warning: No cmt for module Fl_split
  Warning: No cmt for module Findlib_config
  Warning: No cmt for module Fl_metatoken
  Warning: No cmt for module Fl_meta
  Warning: No cmt for module Fl_metascanner
  Warning: No cmt for module Fl_topo
  Warning: No cmt for module Fl_package_base
  Warning: No cmt for module Findlib
  Warning: No cmt for module Fl_args
  Warning: No cmt for module Fl_lint
  findlib:
    { lib_deps = ["findlib.internal"]; units = ; approx = (Some No_cma) }
  findlib.internal:
    { lib_deps = [];
      units =
      Findlib:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Set";
            "Stdlib__Seq"; "Stdlib__List"; "Stdlib__Lexing"; "Stdlib__Lazy";
            "Stdlib__Filename"; "Stdlib__Either"; "Stdlib__Buffer";
            "Stdlib__Array"; "Stdlib"; "Fl_split"; "Fl_package_base";
            "Fl_metatoken"; "Fl_metascanner"; "Fl_compat"; "Findlib_config";
            "Findlib"; "CamlinternalLazy"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Findlib_config:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Seq";
            "Stdlib__List"; "Stdlib__Lazy"; "Stdlib__Filename";
            "Stdlib__Either"; "Stdlib__Buffer"; "Stdlib"; "Fl_split";
            "Fl_compat"; "Findlib_config"; "CamlinternalLazy";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_args:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__List";
            "Stdlib__Hashtbl"; "Stdlib__Either"; "Stdlib__Array";
            "Stdlib__Arg"; "Stdlib"; "Fl_args"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_compat:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Seq";
            "Stdlib__List"; "Stdlib__Either"; "Stdlib"; "Fl_compat";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_lint:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Set"; "Stdlib__Seq"; "Stdlib__Printf";
            "Stdlib__Map"; "Stdlib__List"; "Stdlib__Lexing"; "Stdlib__Either";
            "Stdlib__Buffer"; "Stdlib"; "Fl_metatoken"; "Fl_metascanner";
            "Fl_lint"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_meta:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Lexing";
            "Stdlib__Either"; "Stdlib__Buffer"; "Stdlib"; "Fl_metatoken";
            "Fl_meta"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_metascanner:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Printf";
            "Stdlib__List"; "Stdlib__Lexing"; "Stdlib__Either";
            "Stdlib__Buffer"; "Stdlib"; "Fl_metatoken"; "Fl_metascanner";
            "Fl_meta"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_metatoken:
        { cu_deps = ["Stdlib"; "Fl_metatoken"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_package_base:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Set";
            "Stdlib__Seq"; "Stdlib__Printf"; "Stdlib__List"; "Stdlib__Lexing";
            "Stdlib__Hashtbl"; "Stdlib__Filename"; "Stdlib__Either";
            "Stdlib__Buffer"; "Stdlib__Array"; "Stdlib"; "Fl_topo"; "Fl_split";
            "Fl_package_base"; "Fl_metatoken"; "Fl_metascanner";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_split:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__Sys"; "Stdlib__String"; "Stdlib__Seq";
            "Stdlib__Either"; "Stdlib__Buffer"; "Stdlib"; "Fl_split";
            "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      Fl_topo:
        { cu_deps =
          ["Stdlib__Seq"; "Stdlib__List"; "Stdlib__Either"; "Stdlib";
            "Fl_topo"; "CamlinternalFormatBasics"];
          values = { }; cu_val_deps = []; approx = (Some No_cmt) }
      ; approx = None }
  test.a:
    { lib_deps = ["findlib"];
      units =
      A:
        { cu_deps =
          ["Stdlib__Uchar"; "Stdlib__String"; "Stdlib__Seq"; "Stdlib__Map";
            "Stdlib__Either"; "Stdlib"; "CamlinternalFormatBasics"; "A"];
          values =
          { (A.0 { loc = "a" a/a.ml:1; val_deps = [] })
           (A.1 { loc = "b" a/a.ml:2; val_deps = [A.0; [intf]Stdlib.46] })
           (A.2 { loc = "c" a/a.ml:6; val_deps = [] })
           (A.4 { loc = "d" a/a.ml:9; val_deps = [A.2; A.0; [intf]Stdlib.46] })
           (A.6 { loc = "e" a/a.ml:12; val_deps = [A.4] })
           (A.9 { loc = "ref" a/a.ml:16; val_deps = [A.10] })
           (A.11 { loc = "r" a/a.ml:18; val_deps = [A.9] })
           (A.12 { loc = "f" a/a.ml:20; val_deps = [A.9] })
           (A.13 { loc = "g" a/a.ml:22; val_deps = [A.12] })
           (A.14 { loc = "h" a/a.ml:22; val_deps = [A.12] }) };
          cu_val_deps = [A.9; M; Stdlib.Map.Make; Stdlib.String]; approx = None
          }
      ; approx = None }
  
