///|
test "sorted_map basic set and get" {
  let map = @sorted_map.SortedMap::new_comparable()
  map.set("banana", 2)
  map.set("apple", 1)
  map.set("cherry", 3)

  debug_inspect(map.get("apple"), content="Some(1)")
  debug_inspect(map.get("banana"), content="Some(2)")
  debug_inspect(map.get("cherry"), content="Some(3)")
  debug_inspect(map.get("date"), content="None")
  debug_inspect(map.length(), content="3")
}

///|
test "sorted_map sorted iteration" {
  let map = @sorted_map.SortedMap::new_comparable()
  map.set("c", 3)
  map.set("a", 1)
  map.set("b", 2)
  map.set("d", 4)

  let items = map.iter().to_array()
  // Must be in alphabetical order: a, b, c, d
  debug_inspect(
    items,
    content="[(\"a\", 1), (\"b\", 2), (\"c\", 3), (\"d\", 4)]",
  )
}

///|
test "sorted_map removal and re-balancing" {
  let map = @sorted_map.SortedMap::new_comparable()
  map.set("a", 1)
  map.set("b", 2)
  map.set("c", 3)

  debug_inspect(map.remove("b"), content="Some(2)")
  debug_inspect(map.contains_key("b"), content="false")
  debug_inspect(map.length(), content="2")

  let items = map.iter().to_array()
  debug_inspect(items, content="[(\"a\", 1), (\"c\", 3)]")
}

///|
test "sorted_map clear" {
  let map = @sorted_map.SortedMap::new_comparable()
  map.set("a", 1)
  map.clear()
  debug_inspect(map.length(), content="0")
  debug_inspect(map.is_empty(), content="true")
}

///|
test "sorted_map_missing_remove_and_update" {
  let map = @sorted_map.SortedMap::new_comparable()
  debug_inspect(map.remove("missing"), content="None")
  map.set("key", 1)
  map.set("key", 2)
  debug_inspect(map.length(), content="1")
  debug_inspect(map.get("key"), content="Some(2)")
  debug_inspect(map.iter().to_array(), content="[(\"key\", 2)]")
}
