fn main {
  println("--- Moon Collections Examples ---")
  
  // Example 1: BitSet
  let bs = @bitset.BitSet::new()
  bs.set(10)
  bs.set(100)
  println("BitSet contains 10? " + bs.get(10).to_string())
  println("BitSet contains 99? " + bs.get(99).to_string())

  // Example 2: IndexMap
  let map : @indexmap.IndexMap[String, Int] = @indexmap.IndexMap::new()
  let _ = map.set("first", 1)
  let _ = map.set("second", 2)
  println("IndexMap size: " + map.size().to_string())
  
  println("Iteration order:")
  map.each(fn(k, v) {
    println("- " + k + ": " + v.to_string())
  })
}
