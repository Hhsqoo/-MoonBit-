/// An `IndexSet` is a hash set that preserves the insertion order of its elements.
pub struct IndexSet[T] {
  elements: Array[T]
  map: Map[T, Int]
}

/// Creates a new, empty `IndexSet`.
pub fn[T : Hash + Eq] IndexSet::new() -> IndexSet[T] {
  { elements: [], map: Map::new() }
}

/// Adds a value to the set.
/// Returns `true` if the set did not have this value present, `false` if the value was already present.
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

/// Returns true if the set contains the specified value.
pub fn[T : Hash + Eq] IndexSet::contains(self : IndexSet[T], value : T) -> Bool {
  self.map.contains(value)
}

/// Removes a value from the set, returning `true` if the value was present.
pub fn[T : Hash + Eq] IndexSet::remove(self : IndexSet[T], value : T) -> Bool {
  match self.map.get(value) {
    Some(index) => {
      self.map.remove(value)
      for i = index; i < self.elements.length() - 1; i = i + 1 {
        self.elements[i] = self.elements[i + 1]
        self.map.set(self.elements[i], i)
      }
      let _ = self.elements.pop()
      true
    }
    None => false
  }
}

/// Returns the number of elements in the set.
pub fn[T] IndexSet::size(self : IndexSet[T]) -> Int {
  self.elements.length()
}

/// Iterates over all values in the set in insertion order.
pub fn[T] IndexSet::each(self : IndexSet[T], f : (T) -> Unit) -> Unit {
  for i = 0; i < self.elements.length(); i = i + 1 {
    f(self.elements[i])
  }
}
