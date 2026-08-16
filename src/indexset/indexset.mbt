///|
/// An `IndexSet` is a hash set that preserves the insertion order of its elements.
pub struct IndexSet[T] {
  elements : Array[T]
  map : Map[T, Int]
} derive(Debug)

///|
/// Creates a new, empty `IndexSet`.
///
/// # Example
/// ```mbt check
/// test {
///   let set : IndexSet[String] = IndexSet::new()
///   assert_eq(set.size(), 0)
/// }
/// ```
pub fn[T] IndexSet::new() -> IndexSet[T] {
  { elements: [], map: Default::default() }
}

///|
/// Adds a value to the set.
/// Returns `true` if the set did not have this value present, `false` if the value was already present.
///
/// # Example
/// ```mbt check
/// test {
///   let set = IndexSet::new()
///   assert_eq(set.insert("apple"), true)
///   assert_eq(set.insert("apple"), false)
/// }
/// ```
pub fn[T : Hash + Eq] IndexSet::insert(self : IndexSet[T], value : T) -> Bool {
  match self.map.get(value) {
    Some(_) => false
    None => {
      let index = self.elements.length()
      self.elements.push(value)
      self.map.set(value, index)
      true
    }
  }
}

///|
/// Returns true if the set contains the specified value.
///
/// # Example
/// ```mbt check
/// test {
///   let set = IndexSet::new()
///   let _ = set.insert("apple")
///   assert_eq(set.contains("apple"), true)
///   assert_eq(set.contains("banana"), false)
/// }
/// ```
pub fn[T : Hash + Eq] IndexSet::contains(self : IndexSet[T], value : T) -> Bool {
  self.map.contains(value)
}

///|
/// Removes a value from the set, preserving the insertion order of the remaining elements.
/// Returns `true` if the value was present.
///
/// # Example
/// ```mbt check
/// test {
///   let set = IndexSet::new()
///   let _ = set.insert("a")
///   let _ = set.insert("b")
///   debug_inspect(set.shift_remove("a"), content="true")
///   debug_inspect(set.iter().to_array(), content="[\"b\"]")
/// }
/// ```
pub fn[T : Hash + Eq] IndexSet::shift_remove(
  self : IndexSet[T],
  value : T,
) -> Bool {
  match self.map.get(value) {
    Some(index) => {
      self.map.remove(value)
      for i in index..<(self.elements.length() - 1) {
        self.elements[i] = self.elements[i + 1]
        self.map.set(self.elements[i], i)
      }
      let _ = self.elements.pop()
      true
    }
    None => false
  }
}

///|
/// Removes a value from the set, without preserving the insertion order.
/// Returns `true` if the value was present.
///
/// # Example
/// ```mbt check
/// test {
///   let set = IndexSet::new()
///   let _ = set.insert("a")
///   let _ = set.insert("b")
///   let _ = set.insert("c")
///   debug_inspect(set.swap_remove("a"), content="true")
///   debug_inspect(set.iter().to_array(), content="[\"c\", \"b\"]")
/// }
/// ```
pub fn[T : Hash + Eq] IndexSet::swap_remove(
  self : IndexSet[T],
  value : T,
) -> Bool {
  match self.map.get(value) {
    Some(index) => {
      self.map.remove(value)
      let last_idx = self.elements.length() - 1
      if index < last_idx {
        self.elements[index] = self.elements[last_idx]
        self.map.set(self.elements[index], index)
      }
      let _ = self.elements.pop()
      true
    }
    None => false
  }
}

///|
/// Deprecated: Use `shift_remove` instead.
#deprecated
pub fn[T : Hash + Eq] IndexSet::remove(self : IndexSet[T], value : T) -> Bool {
  self.shift_remove(value)
}

///|
/// Returns the number of elements in the set.
///
/// # Example
/// ```mbt check
/// test {
///   let set = IndexSet::new()
///   let _ = set.insert("a")
///   assert_eq(set.size(), 1)
/// }
/// ```
pub fn[T] IndexSet::size(self : IndexSet[T]) -> Int {
  self.elements.length()
}

///|
/// Returns true if the set contains no elements.
///
/// # Example
/// ```mbt check
/// test {
///   let set : IndexSet[String] = IndexSet::new()
///   assert_eq(set.is_empty(), true)
///   let _ = set.insert("a")
///   assert_eq(set.is_empty(), false)
/// }
/// ```
pub fn[T] IndexSet::is_empty(self : IndexSet[T]) -> Bool {
  self.elements.is_empty()
}

///|
/// Clears the set, removing all values.
///
/// # Example
/// ```mbt check
/// test {
///   let set = IndexSet::new()
///   let _ = set.insert("a")
///   set.clear()
///   assert_eq(set.size(), 0)
/// }
/// ```
pub fn[T] IndexSet::clear(self : IndexSet[T]) -> Unit {
  self.elements.clear()
  self.map.clear()
}

///|
/// Iterates over all values in the set in insertion order.
pub fn[T] IndexSet::each(self : IndexSet[T], f : (T) -> Unit) -> Unit {
  for i in 0..<self.elements.length() {
    f(self.elements[i])
  }
}

///|
/// Returns an iterator over all values in the set in insertion order.
pub fn[T] IndexSet::iter(self : IndexSet[T]) -> Iter[T] {
  self.elements.iter()
}

///|
/// Creates an IndexSet from an iterator over values.
pub fn[T : Hash + Eq] IndexSet::from_iter(iter : Iter[T]) -> IndexSet[T] {
  let set = IndexSet::new()
  iter.each(fn(x) { let _ = set.insert(x) })
  set
}

///|
/// Performs a union operation (in-place), inserting all elements from another set.
pub fn[T : Hash + Eq] IndexSet::union(
  self : IndexSet[T],
  other : IndexSet[T],
) -> Unit {
  other.iter().each(fn(x) { let _ = self.insert(x) })
}

///|
/// Performs an intersection operation (in-place), keeping only elements present in both sets.
pub fn[T : Hash + Eq] IndexSet::intersection(
  self : IndexSet[T],
  other : IndexSet[T],
) -> Unit {
  let common = []
  self.each(fn(x) { if other.contains(x) { common.push(x) } })
  self.clear()
  common.each(fn(x) { let _ = self.insert(x) })
}

///|
/// Performs a difference operation (in-place), removing all elements present in another set.
pub fn[T : Hash + Eq] IndexSet::difference(
  self : IndexSet[T],
  other : IndexSet[T],
) -> Unit {
  other.iter().each(fn(x) { let _ = self.shift_remove(x) })
}

///|
/// Performs a symmetric difference operation (in-place), keeping only elements present in one set but not both.
pub fn[T : Hash + Eq] IndexSet::symmetric_difference(
  self : IndexSet[T],
  other : IndexSet[T],
) -> Unit {
  other
  .iter()
  .each(fn(x) {
    if self.contains(x) {
      let _ = self.shift_remove(x)
    } else {
      let _ = self.insert(x)
    }
  })
}

///|
pub impl[T : Hash + Eq] Eq for IndexSet[T] with fn equal(
  self : IndexSet[T],
  other : IndexSet[T],
) -> Bool {
  if self.size() != other.size() {
    return false
  }
  for i in 0..<self.elements.length() {
    if !other.contains(self.elements[i]) {
      return false
    }
  }
  true
}

///|
pub impl[T : ToJson] ToJson for IndexSet[T] with fn to_json(self : IndexSet[T]) -> Json {
  let arr = []
  for i in 0..<self.elements.length() {
    arr.push(self.elements[i].to_json())
  }
  Json::array(arr)
}
