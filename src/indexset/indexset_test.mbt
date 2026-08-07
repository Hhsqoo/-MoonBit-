///|
test "indexset_basic" {
  let set : IndexSet[String] = IndexSet::new()
  @test.assert_eq(set.size(), 0)

  // Insert elements
  @test.assert_eq(set.insert("apple"), true)
  @test.assert_eq(set.insert("banana"), true)
  @test.assert_eq(set.insert("cherry"), true)

  // Duplicate insert
  @test.assert_eq(set.insert("apple"), false)

  @test.assert_eq(set.size(), 3)
  @test.assert_eq(set.is_empty(), false)

  // Contains
  @test.assert_eq(set.contains("apple"), true)
  @test.assert_eq(set.contains("banana"), true)
  @test.assert_eq(set.contains("pear"), false)
}

///|
test "indexset_remove_and_order" {
  let set : IndexSet[String] = IndexSet::new()
  let _ = set.insert("a")
  let _ = set.insert("b")
  let _ = set.insert("c")

  // Remove middle element (shift_remove)
  @test.assert_eq(set.shift_remove("b"), true)
  @test.assert_eq(set.size(), 2)
  @test.assert_eq(set.contains("b"), false)

  // Add another element
  let _ = set.insert("d")

  // Test iteration order (should be: a, c, d)
  let items = set.iter().to_array()
  @test.assert_eq(items, ["a", "c", "d"])
}

///|
test "indexset_swap_remove" {
  let set : IndexSet[String] = IndexSet::new()
  let _ = set.insert("a")
  let _ = set.insert("b")
  let _ = set.insert("c")

  @test.assert_eq(set.swap_remove("a"), true)
  @test.assert_eq(set.size(), 2)
  @test.assert_eq(set.iter().to_array(), ["c", "b"]) // "c" swapped with "a"
}

///|
test "indexset_set_operations" {
  let s1 = IndexSet::new()
  let _ = s1.insert("a")
  let _ = s1.insert("b")

  let s2 = IndexSet::new()
  let _ = s2.insert("b")
  let _ = s2.insert("c")

  // union
  let u = IndexSet::new()
  u.union(s1)
  u.union(s2)
  @test.assert_eq(u.iter().to_array(), ["a", "b", "c"])

  // intersection
  let i = IndexSet::new()
  let _ = i.insert("a")
  let _ = i.insert("b")
  i.intersection(s2)
  @test.assert_eq(i.iter().to_array(), ["b"])

  // difference
  let d = IndexSet::new()
  let _ = d.insert("a")
  let _ = d.insert("b")
  d.difference(s2)
  @test.assert_eq(d.iter().to_array(), ["a"])

  // symmetric_difference
  let sd = IndexSet::new()
  let _ = sd.insert("a")
  let _ = sd.insert("b")
  sd.symmetric_difference(s2)
  @test.assert_eq(sd.iter().to_array(), ["a", "c"])
}

///|
test "indexset_eq_json" {
  let s1 = IndexSet::new()
  let _ = s1.insert("a")
  let _ = s1.insert("b")

  let s2 = IndexSet::new()
  let _ = s2.insert("b")
  let _ = s2.insert("a")

  @test.assert_eq(s1, s2)

  let json = s1.to_json()
  @test.assert_eq(json.stringify(), "[\"a\",\"b\"]")
}

///|
test "indexset_empty_and_clear" {
  let set : IndexSet[String] = IndexSet::new()
  @test.assert_eq(set.shift_remove("missing"), false)
  @test.assert_eq(set.swap_remove("missing"), false)
  set.clear()
  @test.assert_eq(set.is_empty(), true)
  @test.assert_eq(set.iter().to_array(), [])
}
