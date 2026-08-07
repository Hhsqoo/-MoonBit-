///|
test "sorted_set basic operations" {
  let set = @sorted_set.SortedSet::new_comparable()
  debug_inspect(set.insert("banana"), content="true")
  debug_inspect(set.insert("apple"), content="true")
  debug_inspect(set.insert("apple"), content="false")

  debug_inspect(set.contains("apple"), content="true")
  debug_inspect(set.contains("banana"), content="true")
  debug_inspect(set.contains("cherry"), content="false")
  debug_inspect(set.size(), content="2")
}

///|
test "sorted_set sorted iteration" {
  let set = @sorted_set.SortedSet::new_comparable()
  let _ = set.insert("c")
  let _ = set.insert("a")
  let _ = set.insert("b")

  let elements = set.iter().to_array()
  debug_inspect(elements, content="[\"a\", \"b\", \"c\"]")
}

///|
test "sorted_set removal" {
  let set = @sorted_set.SortedSet::new_comparable()
  let _ = set.insert("a")
  let _ = set.insert("b")

  debug_inspect(set.remove("b"), content="true")
  debug_inspect(set.contains("b"), content="false")
  debug_inspect(set.size(), content="1")

  let elements = set.iter().to_array()
  debug_inspect(elements, content="[\"a\"]")
}

///|
test "sorted_set clear" {
  let set = @sorted_set.SortedSet::new_comparable()
  let _ = set.insert("a")
  set.clear()
  debug_inspect(set.size(), content="0")
  debug_inspect(set.is_empty(), content="true")
}

///|
test "sorted_set_empty_remove_and_clear" {
  let set = @sorted_set.SortedSet::new_comparable()
  debug_inspect(set.remove("missing"), content="false")
  let _ = set.insert("key")
  set.clear()
  debug_inspect(set.size(), content="0")
  debug_inspect(set.iter().to_array(), content="[]")
}
