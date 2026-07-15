///|
/// A `SortedSet` is a sorted set implemented using a balanced BST (AVL Tree).
pub struct SortedSet[T] {
  map : @sorted_map.SortedMap[T, Unit]
} derive(Debug)

///|
/// Creates a new `SortedSet` with a custom comparison function.
///
/// # Example
/// ```mbt check
/// test {
///   let set : SortedSet[Int] = SortedSet::new(fn(a, b) { a - b })
///   assert_eq(set.size(), 0)
/// }
/// ```
pub fn[T] SortedSet::new(compare : (T, T) -> Int) -> SortedSet[T] {
  { map: @sorted_map.SortedMap::new(compare) }
}

///|
/// Creates a new `SortedSet` for comparable elements.
///
/// # Example
/// ```mbt check
/// test {
///   let set : SortedSet[String] = SortedSet::new_comparable()
///   let _ = set.insert("apple")
///   assert_true(set.contains("apple"))
/// }
/// ```
pub fn[T : Compare] SortedSet::new_comparable() -> SortedSet[T] {
  { map: @sorted_map.SortedMap::new_comparable() }
}

///|
/// Inserts an element into the set. Returns true if it was not already present.
///
/// # Example
/// ```mbt check
/// test {
///   let set = SortedSet::new_comparable()
///   assert_true(set.insert("a"))
///   assert_true(set.insert("a") == false)
/// }
/// ```
pub fn[T] SortedSet::insert(self : SortedSet[T], value : T) -> Bool {
  if self.map.contains_key(value) {
    false
  } else {
    self.map.set(value, ())
    true
  }
}

///|
/// Returns true if the set contains the given value.
pub fn[T] SortedSet::contains(self : SortedSet[T], value : T) -> Bool {
  self.map.contains_key(value)
}

///|
/// Removes an element from the set. Returns true if it was present.
///
/// # Example
/// ```mbt check
/// test {
///   let set = SortedSet::new_comparable()
///   let _ = set.insert("a")
///   assert_true(set.remove("a"))
///   assert_true(set.contains("a") == false)
/// }
/// ```
pub fn[T] SortedSet::remove(self : SortedSet[T], value : T) -> Bool {
  match self.map.remove(value) {
    Some(_) => true
    None => false
  }
}

///|
/// Returns the number of elements in the set.
pub fn[T] SortedSet::size(self : SortedSet[T]) -> Int {
  self.map.length()
}

///|
/// Returns true if the set is empty.
pub fn[T] SortedSet::is_empty(self : SortedSet[T]) -> Bool {
  self.map.is_empty()
}

///|
/// Clears the set.
pub fn[T] SortedSet::clear(self : SortedSet[T]) -> Unit {
  self.map.clear()
}

///|
/// Returns an iterator over all elements in sorted order.
pub fn[T] SortedSet::iter(self : SortedSet[T]) -> Iter[T] {
  self.map.iter().map(fn(pair) { pair.0 })
}
