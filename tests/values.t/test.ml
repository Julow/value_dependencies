let a = 42
let b = a + 1

module M = struct
  module N = struct
    let c = 42
  end

  let d = a + N.c
end

let e = M.d
