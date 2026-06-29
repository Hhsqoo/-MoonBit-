test "indexset_basic" {
  let set : IndexSet[String] = IndexSet::new()
  assert_eq(set.size(), 0)
  
  // Insert elements
  assert_eq(set.insert("apple"), true)
  assert_eq(set.insert("banana"), true)
  assert_eq(set.insert("cherry"), true)
  
  // Duplicate insert
  assert_eq(set.insert("apple"), false)
  
  assert_eq(set.size(), 3)
  
  // Contains
  assert_eq(set.contains("apple"), true)
  assert_eq(set.contains("banana"), true)
  assert_eq(set.contains("pear"), false)
}

test "indexset_remove_and_order" {
  let set : IndexSet[String] = IndexSet::new()
  let _ = set.insert("a")
  let _ = set.insert("b")
  let _ = set.insert("c")
  
  // Remove middle element
  assert_eq(set.remove("b"), true)
  assert_eq(set.size(), 2)
  assert_eq(set.contains("b"), false)
  
  // Add another element
  let _ = set.insert("d")
  
  // Test iteration order (should be: a, c, d)
  let items = []
  set.each(fn(v) {
    items.push(v)
  })
  
  assert_eq(items.length(), 3)
  assert_eq(items[0], "a")
  assert_eq(items[1], "c")
  assert_eq(items[2], "d")
}
