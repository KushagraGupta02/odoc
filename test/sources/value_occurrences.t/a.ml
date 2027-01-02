let hidden x = x + 1

let exported y = hidden y

module P = struct
  let cursor = 3
end

let use_p () = P.cursor

let use_exported () = exported 1
