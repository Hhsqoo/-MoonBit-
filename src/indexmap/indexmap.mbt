///|
struct Entry[K, V] {
  key : K
  mut value : V
} derive(Debug)

///|
/// An `IndexMap` is a hash map that preserves the insertion order of its elements.
pub struct IndexMap[K, V] {
  entries : Array[Entry[K, V]]
  map : Map[K, Int]
} derive(Debug)

///|
/// Creates a new, empty `IndexMap`.
///
/// # Example
/// ```mbt check
/// test {
///   let map : IndexMap[String, Int] = IndexMap::new()
///   assert_eq(map.size(), 0)
/// }
/// ```
pub fn[K, V] IndexMap::new() -> IndexMap[K, V] {
  { entries: [], map: Default::default() }
}

///|
/// Inserts a key-value pair into the map.
/// If the map did not have this key present, `None` is returned.
/// If the map did have this key present, the value is updated, and the old value is returned.
///
/// # Example
/// ```mbt check
/// test {
///   let map = IndexMap::new()
///   debug_inspect(map.set("a", 1), content="None")
///   debug_inspect(map.set("a", 2), content="Some(1)")
/// }
/// ```
pub fn[K : Hash + Eq, V] IndexMap::set(
  self : IndexMap[K, V],
  key : K,
  value : V,
) -> V? {
  match self.map.get(key) {
    Some(index) => {
      let old_val = self.entries[index].value
      self.entries[index].value = value
      Some(old_val)
    }
    None => {
      let index = self.entries.length()
      self.entries.push({ key, value })
      self.map.set(key, index)
      None
    }
  }
}

///|
/// Returns a reference to the value corresponding to the key.
///
/// # Example
/// ```mbt check
/// test {
///   let map = IndexMap::new()
///   let _ = map.set("a", 1)
///   debug_inspect(map.get("a"), content="Some(1)")
///   debug_inspect(map.get("b"), content="None")
/// }
/// ```
pub fn[K : Hash + Eq, V] IndexMap::get(self : IndexMap[K, V], key : K) -> V? {
  match self.map.get(key) {
    Some(index) => Some(self.entries[index].value)
    None => None
  }
}

///|
/// Returns true if the map contains a value for the specified key.
///
/// # Example
/// ```mbt check
/// test {
///   let map = IndexMap::new()
///   let _ = map.set("a", 1)
///   assert_eq(map.contains_key("a"), true)
///   assert_eq(map.contains_key("b"), false)
/// }
/// ```
pub fn[K : Hash + Eq, V] IndexMap::contains_key(
  self : IndexMap[K, V],
  key : K,
) -> Bool {
  self.map.contains(key)
}

///|
/// Removes a key from the map, preserving the insertion order of the remaining elements.
/// This shifts all subsequent elements down by one, running in $O(N)$ time.
///
/// # Example
/// ```mbt check
/// test {
///   let map = IndexMap::new()
///   let _ = map.set("a", 1)
///   let _ = map.set("b", 2)
///   debug_inspect(map.shift_remove("a"), content="Some(1)")
///   debug_inspect(map.keys().to_array(), content="[\"b\"]")
/// }
/// ```
pub fn[K : Hash + Eq, V] IndexMap::shift_remove(
  self : IndexMap[K, V],
  key : K,
) -> V? {
  match self.map.get(key) {
    Some(index) => {
      let removed_val = self.entries[index].value
      self.map.remove(key)
      for i in index..<(self.entries.length() - 1) {
        self.entries[i] = self.entries[i + 1]
        self.map.set(self.entries[i].key, i)
      }
      let _ = self.entries.pop()
      Some(removed_val)
    }
    None => None
  }
}

///|
/// Removes a key from the map, without preserving the insertion order.
/// This swaps the removed element with the last element, running in $O(1)$ time.
///
/// # Example
/// ```mbt check
/// test {
///   let map = IndexMap::new()
///   let _ = map.set("a", 1)
///   let _ = map.set("b", 2)
///   let _ = map.set("c", 3)
///   debug_inspect(map.swap_remove("a"), content="Some(1)")
///   // Order changed: "c" swapped into "a"'s place
///   debug_inspect(map.keys().to_array(), content="[\"c\", \"b\"]")
/// }
/// ```
pub fn[K : Hash + Eq, V] IndexMap::swap_remove(
  self : IndexMap[K, V],
  key : K,
) -> V? {
  match self.map.get(key) {
    Some(index) => {
      let removed_val = self.entries[index].value
      self.map.remove(key)
      let last_idx = self.entries.length() - 1
      if index < last_idx {
        self.entries[index] = self.entries[last_idx]
        self.map.set(self.entries[index].key, index)
      }
      let _ = self.entries.pop()
      Some(removed_val)
    }
    None => None
  }
}

///|
/// Deprecated: Use `shift_remove` instead.
#deprecated
pub fn[K : Hash + Eq, V] IndexMap::remove(self : IndexMap[K, V], key : K) -> V? {
  self.shift_remove(key)
}

///|
/// Returns the number of elements in the map.
///
/// # Example
/// ```mbt check
/// test {
///   let map = IndexMap::new()
///   let _ = map.set("a", 1)
///   assert_eq(map.size(), 1)
/// }
/// ```
pub fn[K, V] IndexMap::size(self : IndexMap[K, V]) -> Int {
  self.entries.length()
}

///|
/// Returns true if the map contains no elements.
///
/// # Example
/// ```mbt check
/// test {
///   let map : IndexMap[String, Int] = IndexMap::new()
///   assert_eq(map.is_empty(), true)
///   let _ = map.set("a", 1)
///   assert_eq(map.is_empty(), false)
/// }
/// ```
pub fn[K, V] IndexMap::is_empty(self : IndexMap[K, V]) -> Bool {
  self.entries.is_empty()
}

///|
/// Clears the map, removing all key-value pairs.
///
/// # Example
/// ```mbt check
/// test {
///   let map = IndexMap::new()
///   let _ = map.set("a", 1)
///   map.clear()
///   assert_eq(map.size(), 0)
/// }
/// ```
pub fn[K, V] IndexMap::clear(self : IndexMap[K, V]) -> Unit {
  self.entries.clear()
  self.map.clear()
}

///|
/// Iterates over all key-value pairs in the map in insertion order.
pub fn[K, V] IndexMap::each(self : IndexMap[K, V], f : (K, V) -> Unit) -> Unit {
  for i in 0..<self.entries.length() {
    f(self.entries[i].key, self.entries[i].value)
  }
}

///|
/// Returns an iterator over the keys in insertion order.
pub fn[K, V] IndexMap::keys(self : IndexMap[K, V]) -> Iter[K] {
  self.entries.iter().map(fn(e) { e.key })
}

///|
/// Returns an iterator over the values in insertion order.
pub fn[K, V] IndexMap::values(self : IndexMap[K, V]) -> Iter[V] {
  self.entries.iter().map(fn(e) { e.value })
}

///|
/// Returns an iterator over the key-value pairs in insertion order.
pub fn[K, V] IndexMap::iter(self : IndexMap[K, V]) -> Iter[(K, V)] {
  self.entries.iter().map(fn(e) { (e.key, e.value) })
}

///|
/// Returns an Iter2 iterator over the key-value pairs in insertion order.
pub fn[K, V] IndexMap::iter2(self : IndexMap[K, V]) -> Iter2[K, V] {
  let it = self.iter()
  Iter2::new(fn() { it.next() })
}

///|
/// Creates an IndexMap from an iterator over key-value pairs.
pub fn[K : Hash + Eq, V] IndexMap::from_iter(
  iter : Iter[(K, V)],
) -> IndexMap[K, V] {
  let map = IndexMap::new()
  iter.each(fn(pair) {
    let (k, v) = pair
    let _ = map.set(k, v)
  })
  map
}

///|
/// Returns the value corresponding to the key, or inserts a default value if not present.
pub fn[K : Hash + Eq, V] IndexMap::get_or_init(
  self : IndexMap[K, V],
  key : K,
  default : () -> V,
) -> V {
  match self.get(key) {
    Some(val) => val
    None => {
      let val = default()
      let _ = self.set(key, val)
      val
    }
  }
}

///|
pub impl[K : Hash + Eq, V : Eq] Eq for IndexMap[K, V] with fn equal(
  self : IndexMap[K, V],
  other : IndexMap[K, V],
) -> Bool {
  if self.size() != other.size() {
    return false
  }
  for i in 0..<self.entries.length() {
    let entry = self.entries[i]
    match other.get(entry.key) {
      Some(val) => if val != entry.value { return false }
      None => return false
    }
  }
  true
}

///|
pub impl[K : Show, V : ToJson] ToJson for IndexMap[K, V] with fn to_json(
  self : IndexMap[K, V],
) -> Json {
  let map : Map[String, Json] = Default::default()
  for i in 0..<self.entries.length() {
    let entry = self.entries[i]
    map.set(Show::to_string(entry.key), entry.value.to_json())
  }
  Json::object(map)
}
