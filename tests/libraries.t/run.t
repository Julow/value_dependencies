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
  

  $ value_deps lookup test.b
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
  findlib.internal.Findlib.* -> findlib.internal.Findlib.*
  findlib.internal.Findlib_config.* -> findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  findlib.internal.Fl_args.* -> findlib.internal.Fl_args.*
  findlib.internal.Fl_compat.* -> findlib.internal.Fl_compat.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  findlib.internal.Fl_lint.* -> findlib.internal.Fl_lint.*
  findlib.internal.Fl_meta.* -> findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.*
  findlib.internal.Fl_metascanner.* -> findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_lint.* findlib.internal.Findlib.*
  findlib.internal.Fl_metatoken.* -> findlib.internal.Fl_package_base.* findlib.internal.Fl_metatoken.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Findlib.*
  findlib.internal.Fl_package_base.* -> findlib.internal.Fl_package_base.* findlib.internal.Findlib.*
  findlib.internal.Fl_split.* -> findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  findlib.internal.Fl_topo.* -> findlib.internal.Fl_topo.* findlib.internal.Fl_package_base.*
  findlib.internal.* -> findlib.*
  test.a.A.A.0 -> test.b.B.B.0 test.a.A.A.4 test.a.A.A.1
  test.a.A.A.1 -> test.b.B.B.3test.a.A.A.2 -> test.a.A.A.4
  test.a.A.A.4 -> test.b.B.B.4 test.b.B.B.1 test.a.A.A.6
  test.a.A.A.9 -> test.a.A.A.12 test.a.A.A.11 test.a.A.*
  test.a.A.A.12 -> test.a.A.A.14 test.a.A.A.13
  test.a.A.* -> test.b.B.B.4 test.b.B.* test.b.B.*
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Sys"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Set"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Lexing"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Lazy"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Filename"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Buffer"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib__Array"
  Warning: findlib.internal.Findlib.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Findlib.* depends on unknown module "CamlinternalLazy"
  Warning: findlib.internal.Findlib.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__Sys"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__Lazy"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__Filename"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib__Buffer"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "CamlinternalLazy"
  Warning: findlib.internal.Findlib_config.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__Hashtbl"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__Array"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib__Arg"
  Warning: findlib.internal.Fl_args.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_args.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "Stdlib__Sys"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_compat.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Set"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Printf"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Map"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Lexing"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib__Buffer"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_lint.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "Stdlib__Lexing"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "Stdlib__Buffer"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_meta.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__Printf"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__Lexing"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib__Buffer"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_metascanner.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_metatoken.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_metatoken.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Sys"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Set"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Printf"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Lexing"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Hashtbl"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Filename"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Buffer"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib__Array"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_package_base.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_split.* depends on unknown module "Stdlib__Uchar"
  Warning: findlib.internal.Fl_split.* depends on unknown module "Stdlib__Sys"
  Warning: findlib.internal.Fl_split.* depends on unknown module "Stdlib__String"
  Warning: findlib.internal.Fl_split.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_split.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_split.* depends on unknown module "Stdlib__Buffer"
  Warning: findlib.internal.Fl_split.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_split.* depends on unknown module "CamlinternalFormatBasics"
  Warning: findlib.internal.Fl_topo.* depends on unknown module "Stdlib__Seq"
  Warning: findlib.internal.Fl_topo.* depends on unknown module "Stdlib__List"
  Warning: findlib.internal.Fl_topo.* depends on unknown module "Stdlib__Either"
  Warning: findlib.internal.Fl_topo.* depends on unknown module "Stdlib"
  Warning: findlib.internal.Fl_topo.* depends on unknown module "CamlinternalFormatBasics"
  Warning: test.a.A.* depends on unknown module "Stdlib"
  Warning: test.a.A.* depends on unknown module "Stdlib"
  Warning: test.a.A.A.1 depends on unknown value [intf]Stdlib.46
  Warning: test.a.A.A.4 depends on unknown value [intf]Stdlib.46
  Warning: test.a.A.A.9 depends on unknown value A.10
  Warning: test.b.B.B.5 depends on unknown value [intf]C.0
