let yojson = Alcotest.testable Yojson.Safe.pp Yojson.Safe.equal

module Basic = struct
  let yojson = Alcotest.testable Yojson.Basic.pp Yojson.Basic.equal
end
