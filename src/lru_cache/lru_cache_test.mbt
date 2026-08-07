///|
test "lru_cache get and set" {
  let cache = @lru_cache.LruCache::new(2)
  cache.set("a", 1)
  cache.set("b", 2)
  debug_inspect(cache.get("a"), content="Some(1)")
  debug_inspect(cache.get("b"), content="Some(2)")
  debug_inspect(cache.get("c"), content="None")
}

///|
test "lru_cache eviction" {
  let cache = @lru_cache.LruCache::new(2)
  cache.set("a", 1)
  cache.set("b", 2)
  cache.set("c", 3) // evicts a
  debug_inspect(cache.get("a"), content="None")
  debug_inspect(cache.get("b"), content="Some(2)")
  debug_inspect(cache.get("c"), content="Some(3)")
}

///|
test "lru_cache access updates recency" {
  let cache = @lru_cache.LruCache::new(2)
  cache.set("a", 1)
  cache.set("b", 2)
  let _ = cache.get("a") // accesses a, making it MRU
  cache.set("c", 3) // evicts b instead of a
  debug_inspect(cache.get("a"), content="Some(1)")
  debug_inspect(cache.get("b"), content="None")
  debug_inspect(cache.get("c"), content="Some(3)")
}

///|
test "lru_cache remove" {
  let cache = @lru_cache.LruCache::new(3)
  cache.set("a", 1)
  cache.set("b", 2)
  debug_inspect(cache.remove("a"), content="Some(1)")
  debug_inspect(cache.get("a"), content="None")
  debug_inspect(cache.length(), content="1")
}

///|
test "lru_cache clear" {
  let cache = @lru_cache.LruCache::new(2)
  cache.set("a", 1)
  cache.set("b", 2)
  cache.clear()
  debug_inspect(cache.length(), content="0")
  debug_inspect(cache.is_empty(), content="true")
}

///|
test "lru_cache iter" {
  let cache = @lru_cache.LruCache::new(3)
  cache.set("a", 1)
  cache.set("b", 2)
  cache.set("c", 3)
  let items = cache.iter().to_array()
  debug_inspect(items, content="[(\"a\", 1), (\"b\", 2), (\"c\", 3)]")

  // Access "a", making it MRU (it should be last in iteration)
  let _ = cache.get("a")
  let items_after = cache.iter().to_array()
  debug_inspect(items_after, content="[(\"b\", 2), (\"c\", 3), (\"a\", 1)]")
}

///|
test "lru_cache_zero_capacity_is_safe" {
  let cache = @lru_cache.LruCache::new(0)
  cache.set("a", 1)
  cache.set("b", 2)
  debug_inspect(cache.length(), content="1")
  debug_inspect(cache.get("a"), content="None")
  debug_inspect(cache.get("b"), content="Some(2)")
}

///|
test "lru_cache_update_does_not_grow" {
  let cache = @lru_cache.LruCache::new(2)
  cache.set("a", 1)
  cache.set("b", 2)
  cache.set("a", 3)
  debug_inspect(cache.length(), content="2")
  debug_inspect(cache.iter().to_array(), content="[(\"b\", 2), (\"a\", 3)]")
}
