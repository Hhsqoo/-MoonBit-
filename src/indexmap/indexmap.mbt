struct Entry[K, V] {
  key: K
  mut value: V
}

/// An `IndexMap` is a hash map that preserves the insertion order of its elements.
pub struct IndexMap[K, V] {
  entries: Array[Entry[K, V]]
  map: Map[K, Int]
}

/// Creates a new, empty `IndexMap`.
pub fn[K : Hash + Eq, V] IndexMap::new() -> IndexMap[K, V] {
  { entries: [], map: Map::new() }
}

/// Inserts a key-value pair into the map.
/// If the map did not have this key present, `None` is returned.
/// If the map did have this key present, the value is updated, and the old value is returned.
pub fn[K : Hash + Eq, V] IndexMap::set(self : IndexMap[K, V], key : K, value : V) -> Option[V] {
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

/// Returns a reference to the value corresponding to the key.
pub fn[K : Hash + Eq, V] IndexMap::get(self : IndexMap[K, V], key : K) -> Option[V] {
  match self.map.get(key) {
    Some(index) => Some(self.entries[index].value)
    None => None
  }
}

/// Returns true if the map contains a value for the specified key.
pub fn[K : Hash + Eq, V] IndexMap::contains_key(self : IndexMap[K, V], key : K) -> Bool {
  self.map.contains(key)
}

/// Removes a key from the map, returning the value at the key if the key was previously in the map.
pub fn[K : Hash + Eq, V] IndexMap::remove(self : IndexMap[K, V], key : K) -> Option[V] {
  match self.map.get(key) {
    Some(index) => {
      let removed_val = self.entries[index].value
      self.map.remove(key)
      for i = index; i < self.entries.length() - 1; i = i + 1 {
        self.entries[i] = self.entries[i + 1]
        self.map.set(self.entries[i].key, i)
      }
      let _ = self.entries.pop()
      Some(removed_val)
    }
    None => None
  }
}

/// Returns the number of elements in the map.
pub fn[K, V] IndexMap::size(self : IndexMap[K, V]) -> Int {
  self.entries.length()
}

/// Iterates over all key-value pairs in the map in insertion order.
pub fn[K, V] IndexMap::each(self : IndexMap[K, V], f : (K, V) -> Unit) -> Unit {
  for i = 0; i < self.entries.length(); i = i + 1 {
    f(self.entries[i].key, self.entries[i].value)
  }
}
