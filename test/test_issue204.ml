(* Issue #204: 1e999 parses fine but crashes the std writer *)
let () =
  let json = "[1e999]" in
  let parsed = Yojson.Safe.from_string json in
  let output = Yojson.Safe.to_string parsed in
  Alcotest.(check string "roundtrip" "[Infinity]" output)

let () =
  (* negative infinity *)
  let json = "[ -1e999 ]" in
  let parsed = Yojson.Safe.from_string json in
  let output = Yojson.Safe.to_string parsed in
  Alcotest.(check string "roundtrip neg" "[-Infinity]" output)
