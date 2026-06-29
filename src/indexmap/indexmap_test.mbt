test "indexmap_basic" {
  let map : IndexMap[String, Int] = IndexMap::new()
  assert_eq(map.size(), 0)
  
  // Set elements
  assert_eq(map.set("a", 1), None)
  assert_eq(map.set("b", 2), None)
  assert_eq(map.set("c", 3), None)
  
  assert_eq(map.size(), 3)
  
  // Get elements
  assert_eq(map.get("a"), Some(1))
  assert_eq(map.get("b"), Some(2))
  assert_eq(map.get("c"), Some(3))
  assert_eq(map.get("d"), None)
  
  // Update elements
  assert_eq(map.set("a", 10), Some(1))
  assert_eq(map.get("a"), Some(10))
  
  // Contains key
  assert_eq(map.contains_key("b"), true)
  assert_eq(map.contains_key("z"), false)
}

test "indexmap_remove_and_order" {
  let map : IndexMap[String, Int] = IndexMap::new()
  let _ = map.set("a", 1)
  let _ = map.set("b", 2)
  let _ = map.set("c", 3)
  
  // Remove middle element
  assert_eq(map.remove("b"), Some(2))
  assert_eq(map.size(), 2)
  assert_eq(map.get("b"), None)
  assert_eq(map.contains_key("b"), false)
  
  // Add another element
  let _ = map.set("d", 4)
  
  // Test iteration order (should be: a, c, d)
  let keys = []
  let values = []
  map.each(fn(k, v) {
    keys.push(k)
    values.push(v)
  })
  
  assert_eq(keys.length(), 3)
  assert_eq(keys[0], "a")
  assert_eq(keys[1], "c")
  assert_eq(keys[2], "d")
  
  assert_eq(values[0], 1)
  assert_eq(values[1], 3)
  assert_eq(values[2], 4)
}
