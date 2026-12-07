let a = 42
let b = a + 1

module M = struct
  module N = struct
    let c = 42
  end

  let d = a + N.c
end

let e = M.d

type 'a r = { r : 'a }

let ref v = { r = v }

let { r } = ref 0
let { r = _ } = ref 0
let { r = f } = ref 0

let g as h = f

module Alias = M
module Sm = Map.Make (String)
