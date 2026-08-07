///|
test "indexmap_basic" {
  let map : IndexMap[String, Int] = IndexMap::new()
  @test.assert_eq(map.size(), 0)

  // Set elements
  @test.assert_eq(map.set("a", 1), None)
  @test.assert_eq(map.set("b", 2), None)
  @test.assert_eq(map.set("c", 3), None)

  @test.assert_eq(map.size(), 3)
  @test.assert_eq(map.is_empty(), false)

  // Get elements
  @test.assert_eq(map.get("a"), Some(1))
  @test.assert_eq(map.get("b"), Some(2))
  @test.assert_eq(map.get("c"), Some(3))
  @test.assert_eq(map.get("d"), None)

  // Update elements
  @test.assert_eq(map.set("a", 10), Some(1))
  @test.assert_eq(map.get("a"), Some(10))

  // Contains key
  @test.assert_eq(map.contains_key("b"), true)
  @test.assert_eq(map.contains_key("z"), false)
}

///|
test "indexmap_remove_and_order" {
  let map : IndexMap[String, Int] = IndexMap::new()
  let _ = map.set("a", 1)
  let _ = map.set("b", 2)
  let _ = map.set("c", 3)

  // Remove middle element (shift_remove)
  @test.assert_eq(map.shift_remove("b"), Some(2))
  @test.assert_eq(map.size(), 2)
  @test.assert_eq(map.get("b"), None)
  @test.assert_eq(map.contains_key("b"), false)

  // Add another element
  let _ = map.set("d", 4)

  // Test iteration order (should be: a, c, d)
  let keys = map.keys().to_array()
  let values = map.values().to_array()

  @test.assert_eq(keys, ["a", "c", "d"])
  @test.assert_eq(values, [1, 3, 4])
}

///|
test "indexmap_swap_remove" {
  let map : IndexMap[String, Int] = IndexMap::new()
  let _ = map.set("a", 1)
  let _ = map.set("b", 2)
  let _ = map.set("c", 3)

  // swap_remove
  @test.assert_eq(map.swap_remove("a"), Some(1))
  @test.assert_eq(map.size(), 2)
  @test.assert_eq(map.keys().to_array(), ["c", "b"]) // "c" swapped with "a"
  @test.assert_eq(map.values().to_array(), [3, 2])
}

///|
test "indexmap_iterators" {
  let map : IndexMap[String, Int] = IndexMap::new()
  let _ = map.set("a", 1)
  let _ = map.set("b", 2)

  // iter
  let pairs = map.iter().to_array()
  @test.assert_eq(pairs, [("a", 1), ("b", 2)])

  // from_iter
  let map2 = IndexMap::from_iter(pairs.iter())
  @test.assert_eq(map, map2)

  // get_or_init
  @test.assert_eq(map.get_or_init("a", fn() { 10 }), 1)
  @test.assert_eq(map.get_or_init("c", fn() { 3 }), 3)
  @test.assert_eq(map.get("c"), Some(3))
}

///|
test "indexmap_eq_json" {
  let m1 = IndexMap::new()
  let _ = m1.set("a", 1)
  let _ = m1.set("b", 2)

  let m2 = IndexMap::new()
  let _ = m2.set("b", 2)
  let _ = m2.set("a", 1)

  // Eq is order-independent
  @test.assert_eq(m1, m2)

  // ToJson
  let json = m1.to_json()
  @test.assert_eq(json.stringify(), "{\"a\":1,\"b\":2}")
}

///|
test "indexmap_empty_and_missing_mutations" {
  let map : IndexMap[String, Int] = IndexMap::new()
  @test.assert_eq(map.shift_remove("missing"), None)
  @test.assert_eq(map.swap_remove("missing"), None)
  @test.assert_eq(map.get_or_init("created", fn() { 7 }), 7)
  @test.assert_eq(map.get_or_init("created", fn() { 8 }), 7)
  @test.assert_eq(map.keys().to_array(), ["created"])
}

///|
test "indexmap_update_keeps_position" {
  let map : IndexMap[String, Int] = IndexMap::new()
  let _ = map.set("first", 1)
  let _ = map.set("second", 2)
  let _ = map.set("first", 10)
  @test.assert_eq(map.keys().to_array(), ["first", "second"])
  @test.assert_eq(map.values().to_array(), [10, 2])
}
