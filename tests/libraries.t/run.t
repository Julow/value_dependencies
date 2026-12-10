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
  stdlib.CamlinternalFormat.* -> stdlib.Stdlib__Scanf.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Format.* stdlib.CamlinternalFormat.*
  stdlib.CamlinternalFormatBasics.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__Unit.* stdlib.Stdlib__Uchar.* stdlib.Stdlib__Type.* stdlib.Stdlib__Sys.* stdlib.Stdlib__StringLabels.* stdlib.Stdlib__String.* stdlib.Stdlib__StdLabels.* stdlib.Stdlib__Stack.* stdlib.Stdlib__Set.* stdlib.Stdlib__Seq.* stdlib.Stdlib__Semaphore.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Result.* stdlib.Stdlib__Repr.* stdlib.Stdlib__Random.* stdlib.Stdlib__Queue.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Pqueue.* stdlib.Stdlib__Parsing.* stdlib.Stdlib__Pair.* stdlib.Stdlib__Out_channel.* stdlib.Stdlib__Option.* stdlib.Stdlib__Oo.* stdlib.Stdlib__Obj.* stdlib.Stdlib__Nativeint.* stdlib.Stdlib__Mutex.* stdlib.Stdlib__MoreLabels.* stdlib.Stdlib__Marshal.* stdlib.Stdlib__Map.* stdlib.Stdlib__ListLabels.* stdlib.Stdlib__List.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__Lazy.* stdlib.Stdlib__Int64.* stdlib.Stdlib__Int32.* stdlib.Stdlib__Int.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Iarray.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Fun.* stdlib.Stdlib__Format.* stdlib.Stdlib__Float.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Either.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Condition.* stdlib.Stdlib__Complex.* stdlib.Stdlib__Char.* stdlib.Stdlib__Callback.* stdlib.Stdlib__BytesLabels.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Bool.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib__Atomic.* stdlib.Stdlib__ArrayLabels.* stdlib.Stdlib__Array.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.* stdlib.CamlinternalLazy.* stdlib.CamlinternalFormatBasics.* stdlib.CamlinternalFormat.* findlib.internal.Fl_topo.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metatoken.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Fl_compat.* findlib.internal.Fl_args.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.CamlinternalLazy.* -> stdlib.Stdlib__Seq.* stdlib.Stdlib__Lazy.* stdlib.Stdlib__Ephemeron.* stdlib.CamlinternalMod.* stdlib.CamlinternalLazy.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.CamlinternalMod.* -> stdlib.CamlinternalMod.*
  stdlib.CamlinternalOO.* -> stdlib.Stdlib__Oo.* stdlib.Stdlib__Dynarray.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.*
  stdlib.Stdlib.* -> test.a.A.* test.a.A.* stdlib.Stdlib__Weak.* stdlib.Stdlib__Unit.* stdlib.Stdlib__Uchar.* stdlib.Stdlib__Type.* stdlib.Stdlib__Sys.* stdlib.Stdlib__StringLabels.* stdlib.Stdlib__String.* stdlib.Stdlib__StdLabels.* stdlib.Stdlib__Stack.* stdlib.Stdlib__Set.* stdlib.Stdlib__Seq.* stdlib.Stdlib__Semaphore.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Result.* stdlib.Stdlib__Repr.* stdlib.Stdlib__Random.* stdlib.Stdlib__Queue.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Pqueue.* stdlib.Stdlib__Parsing.* stdlib.Stdlib__Pair.* stdlib.Stdlib__Out_channel.* stdlib.Stdlib__Option.* stdlib.Stdlib__Oo.* stdlib.Stdlib__Obj.* stdlib.Stdlib__Nativeint.* stdlib.Stdlib__Mutex.* stdlib.Stdlib__MoreLabels.* stdlib.Stdlib__Marshal.* stdlib.Stdlib__Map.* stdlib.Stdlib__ListLabels.* stdlib.Stdlib__List.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__Lazy.* stdlib.Stdlib__Int64.* stdlib.Stdlib__Int32.* stdlib.Stdlib__Int.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Iarray.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Fun.* stdlib.Stdlib__Format.* stdlib.Stdlib__Float.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Either.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Condition.* stdlib.Stdlib__Complex.* stdlib.Stdlib__Char.* stdlib.Stdlib__Callback.* stdlib.Stdlib__BytesLabels.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Bool.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib__Atomic.* stdlib.Stdlib__ArrayLabels.* stdlib.Stdlib__Array.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.* stdlib.CamlinternalLazy.* stdlib.CamlinternalFormat.* findlib.internal.Fl_topo.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metatoken.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Fl_compat.* findlib.internal.Fl_args.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Arg.* -> stdlib.Stdlib__Arg.* stdlib.Stdlib.* findlib.internal.Fl_args.*
  stdlib.Stdlib__Array.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__String.* stdlib.Stdlib__Random.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Parsing.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__Iarray.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Format.* stdlib.Stdlib__Float.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib__ArrayLabels.* stdlib.Stdlib__Array.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.* findlib.internal.Fl_package_base.* findlib.internal.Fl_args.* findlib.internal.Findlib.*
  stdlib.Stdlib__ArrayLabels.* -> stdlib.Stdlib__ArrayLabels.* stdlib.Stdlib.*
  stdlib.Stdlib__Atomic.* -> stdlib.Stdlib__Seq.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Atomic.* stdlib.Stdlib.* stdlib.CamlinternalOO.*
  stdlib.Stdlib__Bigarray.* -> stdlib.Stdlib__Random.* stdlib.Stdlib__Out_channel.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib.*
  stdlib.Stdlib__Bool.* -> stdlib.Stdlib__Bool.* stdlib.Stdlib.*
  stdlib.Stdlib__Buffer.* -> stdlib.Stdlib__Scanf.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Format.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalFormat.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Bytes.* -> stdlib.Stdlib__String.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Random.* stdlib.Stdlib__Marshal.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Format.* stdlib.Stdlib__Digest.* stdlib.Stdlib__BytesLabels.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Buffer.* stdlib.Stdlib.* stdlib.CamlinternalFormat.*
  stdlib.Stdlib__BytesLabels.* -> stdlib.Stdlib__BytesLabels.* stdlib.Stdlib.*
  stdlib.Stdlib__Callback.* -> stdlib.Stdlib__Effect.* stdlib.Stdlib__Callback.* stdlib.Stdlib.*
  stdlib.Stdlib__Char.* -> stdlib.Stdlib__Uchar.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Char.* stdlib.Stdlib__Bytes.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalFormat.*
  stdlib.Stdlib__Complex.* -> stdlib.Stdlib__Random.* stdlib.Stdlib__Out_channel.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Complex.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib.*
  stdlib.Stdlib__Condition.* -> stdlib.Stdlib__Semaphore.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Condition.* stdlib.Stdlib.*
  stdlib.Stdlib__Digest.* -> stdlib.Stdlib__Random.* stdlib.Stdlib__Digest.* stdlib.Stdlib.*
  stdlib.Stdlib__Domain.* -> stdlib.Stdlib__Random.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Format.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Domain.* stdlib.Stdlib.*
  stdlib.Stdlib__Dynarray.* -> stdlib.Stdlib__Pqueue.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib.*
  stdlib.Stdlib__Effect.* -> stdlib.Stdlib__Effect.* stdlib.Stdlib.*
  stdlib.Stdlib__Either.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__StringLabels.* stdlib.Stdlib__String.* stdlib.Stdlib__Stack.* stdlib.Stdlib__Set.* stdlib.Stdlib__Seq.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Result.* stdlib.Stdlib__Random.* stdlib.Stdlib__Queue.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Pqueue.* stdlib.Stdlib__Parsing.* stdlib.Stdlib__Option.* stdlib.Stdlib__MoreLabels.* stdlib.Stdlib__Marshal.* stdlib.Stdlib__Map.* stdlib.Stdlib__ListLabels.* stdlib.Stdlib__List.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Iarray.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Format.* stdlib.Stdlib__Float.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Either.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Complex.* stdlib.Stdlib__BytesLabels.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib__ArrayLabels.* stdlib.Stdlib__Array.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.* stdlib.CamlinternalFormat.* findlib.internal.Fl_topo.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Fl_compat.* findlib.internal.Fl_args.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Ephemeron.* -> stdlib.Stdlib__Ephemeron.* stdlib.Stdlib.*
  stdlib.Stdlib__Filename.* -> stdlib.Stdlib__Filename.* stdlib.Stdlib.* findlib.internal.Fl_package_base.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Float.* -> stdlib.Stdlib__Float.* stdlib.Stdlib__Complex.* stdlib.Stdlib.*
  stdlib.Stdlib__Format.* -> stdlib.Stdlib__Format.* stdlib.Stdlib.*
  stdlib.Stdlib__Fun.* -> stdlib.Stdlib__Out_channel.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Fun.* stdlib.Stdlib__Filename.* stdlib.Stdlib.*
  stdlib.Stdlib__Gc.* -> stdlib.Stdlib__Gc.* stdlib.Stdlib.*
  stdlib.Stdlib__Hashtbl.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__MoreLabels.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib.* findlib.internal.Fl_package_base.* findlib.internal.Fl_args.*
  stdlib.Stdlib__Iarray.* -> stdlib.Stdlib__Iarray.* stdlib.Stdlib.*
  stdlib.Stdlib__In_channel.* -> stdlib.Stdlib__In_channel.* stdlib.Stdlib__Digest.* stdlib.Stdlib.*
  stdlib.Stdlib__Int.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__String.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__Int.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Format.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalFormat.*
  stdlib.Stdlib__Int32.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__Type.* stdlib.Stdlib__Random.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Parsing.* stdlib.Stdlib__Oo.* stdlib.Stdlib__Obj.* stdlib.Stdlib__Lazy.* stdlib.Stdlib__Int32.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Fun.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Callback.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.* stdlib.CamlinternalLazy.*
  stdlib.Stdlib__Int64.* -> stdlib.Stdlib__Random.* stdlib.Stdlib__Int64.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib.*
  stdlib.Stdlib__Lazy.* -> stdlib.Stdlib__Seq.* stdlib.Stdlib__Lazy.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib.* stdlib.CamlinternalMod.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Lexing.* -> stdlib.Stdlib__Parsing.* stdlib.Stdlib__Lexing.* stdlib.Stdlib.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Findlib.*
  stdlib.Stdlib__List.* -> stdlib.Stdlib__String.* stdlib.Stdlib__Stack.* stdlib.Stdlib__Set.* stdlib.Stdlib__Map.* stdlib.Stdlib__ListLabels.* stdlib.Stdlib__List.* stdlib.Stdlib__Format.* stdlib.Stdlib__Float.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* findlib.internal.Fl_topo.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_lint.* findlib.internal.Fl_compat.* findlib.internal.Fl_args.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__ListLabels.* -> stdlib.Stdlib__ListLabels.* stdlib.Stdlib.*
  stdlib.Stdlib__Map.* -> stdlib.Stdlib__MoreLabels.* stdlib.Stdlib__Map.* stdlib.Stdlib.* stdlib.CamlinternalOO.* findlib.internal.Fl_lint.*
  stdlib.Stdlib__Marshal.* -> stdlib.Stdlib__Marshal.* stdlib.Stdlib.*
  stdlib.Stdlib__MoreLabels.* -> stdlib.Stdlib__MoreLabels.* stdlib.Stdlib.*
  stdlib.Stdlib__Mutex.* -> stdlib.Stdlib__Semaphore.* stdlib.Stdlib__Mutex.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Condition.* stdlib.Stdlib.*
  stdlib.Stdlib__Nativeint.* -> stdlib.Stdlib__Random.* stdlib.Stdlib__Nativeint.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib.*
  stdlib.Stdlib__Obj.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__Type.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Parsing.* stdlib.Stdlib__Oo.* stdlib.Stdlib__Obj.* stdlib.Stdlib__Lazy.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Fun.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Callback.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.* stdlib.CamlinternalLazy.*
  stdlib.Stdlib__Oo.* -> stdlib.Stdlib__Oo.* stdlib.Stdlib.*
  stdlib.Stdlib__Option.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__Option.* stdlib.Stdlib.*
  stdlib.Stdlib__Out_channel.* -> stdlib.Stdlib__Out_channel.* stdlib.Stdlib.*
  stdlib.Stdlib__Pair.* -> stdlib.Stdlib__Pair.* stdlib.Stdlib.*
  stdlib.Stdlib__Parsing.* -> stdlib.Stdlib__Parsing.* stdlib.Stdlib.*
  stdlib.Stdlib__Pqueue.* -> stdlib.Stdlib__Pqueue.* stdlib.Stdlib.*
  stdlib.Stdlib__Printexc.* -> stdlib.Stdlib__Printexc.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Fun.* stdlib.Stdlib__Effect.* stdlib.Stdlib.*
  stdlib.Stdlib__Printf.* -> stdlib.Stdlib__Scanf.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_lint.*
  stdlib.Stdlib__Queue.* -> stdlib.Stdlib__Queue.* stdlib.Stdlib__Format.* stdlib.Stdlib.*
  stdlib.Stdlib__Random.* -> stdlib.Stdlib__Random.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib.*
  stdlib.Stdlib__Repr.* -> stdlib.Stdlib__Repr.* stdlib.Stdlib.*
  stdlib.Stdlib__Result.* -> stdlib.Stdlib__Result.* stdlib.Stdlib.*
  stdlib.Stdlib__Scanf.* -> stdlib.Stdlib__Scanf.* stdlib.Stdlib.*
  stdlib.Stdlib__Semaphore.* -> stdlib.Stdlib__Semaphore.* stdlib.Stdlib.*
  stdlib.Stdlib__Seq.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__StringLabels.* stdlib.Stdlib__String.* stdlib.Stdlib__Stack.* stdlib.Stdlib__Set.* stdlib.Stdlib__Seq.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Result.* stdlib.Stdlib__Random.* stdlib.Stdlib__Queue.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Pqueue.* stdlib.Stdlib__Parsing.* stdlib.Stdlib__Option.* stdlib.Stdlib__MoreLabels.* stdlib.Stdlib__Marshal.* stdlib.Stdlib__Map.* stdlib.Stdlib__ListLabels.* stdlib.Stdlib__List.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Iarray.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Format.* stdlib.Stdlib__Float.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Complex.* stdlib.Stdlib__BytesLabels.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib__ArrayLabels.* stdlib.Stdlib__Array.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalMod.* stdlib.CamlinternalFormat.* findlib.internal.Fl_topo.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Fl_compat.* findlib.internal.Fl_args.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Set.* -> stdlib.Stdlib__Set.* stdlib.Stdlib__MoreLabels.* stdlib.Stdlib.* findlib.internal.Fl_package_base.* findlib.internal.Fl_lint.* findlib.internal.Findlib.*
  stdlib.Stdlib__Stack.* -> stdlib.Stdlib__Stack.* stdlib.Stdlib__Format.* stdlib.Stdlib.*
  stdlib.Stdlib__StdLabels.* -> stdlib.Stdlib__StdLabels.* stdlib.Stdlib.*
  stdlib.Stdlib__String.* -> stdlib.Stdlib__StringLabels.* stdlib.Stdlib__String.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Random.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Format.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Digest.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalFormat.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_compat.* findlib.internal.Fl_args.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__StringLabels.* -> stdlib.Stdlib__StringLabels.* stdlib.Stdlib.*
  stdlib.Stdlib__Sys.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib__Sys.* stdlib.Stdlib__Random.* stdlib.Stdlib__Obj.* stdlib.Stdlib__Nativeint.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__Int32.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Ephemeron.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Domain.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Bigarray.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalLazy.* stdlib.CamlinternalFormat.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_compat.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Type.* -> stdlib.Stdlib__Type.* stdlib.Stdlib.*
  stdlib.Stdlib__Uchar.* -> stdlib.Stdlib__Uchar.* stdlib.Stdlib__StringLabels.* stdlib.Stdlib__String.* stdlib.Stdlib__Scanf.* stdlib.Stdlib__Random.* stdlib.Stdlib__Printf.* stdlib.Stdlib__Printexc.* stdlib.Stdlib__Marshal.* stdlib.Stdlib__Lexing.* stdlib.Stdlib__In_channel.* stdlib.Stdlib__Hashtbl.* stdlib.Stdlib__Gc.* stdlib.Stdlib__Format.* stdlib.Stdlib__Filename.* stdlib.Stdlib__Effect.* stdlib.Stdlib__Dynarray.* stdlib.Stdlib__Digest.* stdlib.Stdlib__BytesLabels.* stdlib.Stdlib__Bytes.* stdlib.Stdlib__Buffer.* stdlib.Stdlib__Arg.* stdlib.Stdlib.* stdlib.CamlinternalOO.* stdlib.CamlinternalFormat.* findlib.internal.Fl_split.* findlib.internal.Fl_package_base.* findlib.internal.Fl_metascanner.* findlib.internal.Fl_meta.* findlib.internal.Fl_lint.* findlib.internal.Fl_compat.* findlib.internal.Fl_args.* findlib.internal.Findlib_config.* findlib.internal.Findlib.*
  stdlib.Stdlib__Unit.* -> stdlib.Stdlib__Unit.* stdlib.Stdlib.*
  stdlib.Stdlib__Weak.* -> stdlib.Stdlib__Weak.* stdlib.Stdlib.*
  test.a.A.A.0 -> test.b.B.B.0 test.a.A.A.4 test.a.A.A.1
  test.a.A.A.1 -> test.b.B.B.3test.a.A.A.2 -> test.a.A.A.4
  test.a.A.A.4 -> test.b.B.B.4 test.b.B.B.1 test.a.A.A.6
  test.a.A.A.9 -> test.a.A.A.12 test.a.A.A.11 test.a.A.*
  test.a.A.A.12 -> test.a.A.A.14 test.a.A.A.13
  test.a.A.* -> test.b.B.B.4 test.b.B.* test.b.B.*
  Warning: test.a.A.A.1 depends on unknown value [intf]Stdlib.46
  Warning: test.a.A.A.4 depends on unknown value [intf]Stdlib.46
  Warning: test.a.A.A.9 depends on unknown value A.10
  Warning: test.b.B.B.5 depends on unknown value [intf]C.0
