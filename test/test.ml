let () =
  Alcotest.run "Yojson"
    [
      ("equality", Test_monomorphic.equality);
      ("read", Test_read.single_json);
      ( "roundtrip",
        [
          Alcotest.test_case "overflow_to_infinity" `Quick (fun () ->
              Alcotest.(check string)
                __LOC__ "[Infinity]"
                (Yojson.Safe.to_string (Yojson.Safe.from_string "[1e999]")));
          Alcotest.test_case "neg_overflow" `Quick (fun () ->
              Alcotest.(check string)
                __LOC__ "[-Infinity]"
                (Yojson.Safe.to_string (Yojson.Safe.from_string "[-1e999]")));
        ] );
      ("write", Test_write.single_json);
      ("util", Test_util.tests);
    ]
