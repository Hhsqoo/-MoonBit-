///|
struct Node[K, V] {
  key : K
  mut value : V
  mut prev : Node[K, V]?
  mut next : Node[K, V]?
} derive(Debug)

///|
/// An `LruCache` is a fixed-size cache that discards the least recently used items first.
pub struct LruCache[K, V] {
  capacity : Int
  map : Map[K, Node[K, V]]
  mut head : Node[K, V]?
  mut tail : Node[K, V]?
} derive(Debug)

///|
/// Creates a new `LruCache` with the given capacity.
///
/// # Example
/// ```mbt check
/// test {
///   let cache : LruCache[String, Int] = LruCache::new(2)
///   assert_eq(cache.length(), 0)
/// }
/// ```
pub fn[K, V] LruCache::new(capacity : Int) -> LruCache[K, V] {
  let cap = if capacity <= 0 { 1 } else { capacity }
  { capacity: cap, map: Default::default(), head: None, tail: None }
}

///|
fn[K, V] LruCache::remove_node(
  self : LruCache[K, V],
  node : Node[K, V],
) -> Unit {
  let prev = node.prev
  let next = node.next
  match prev {
    Some(p) => p.next = next
    None => self.head = next
  }
  match next {
    Some(n) => n.prev = prev
    None => self.tail = prev
  }
  node.prev = None
  node.next = None
}

///|
fn[K, V] LruCache::push_tail(self : LruCache[K, V], node : Node[K, V]) -> Unit {
  match self.tail {
    Some(t) => {
      t.next = Some(node)
      node.prev = Some(t)
      node.next = None
      self.tail = Some(node)
    }
    None => {
      self.head = Some(node)
      self.tail = Some(node)
      node.prev = None
      node.next = None
    }
  }
}

///|
/// Retrieves a value from the cache. If it exists, it is marked as most recently used.
///
/// # Example
/// ```mbt check
/// test {
///   let cache = LruCache::new(2)
///   cache.set("a", 1)
///   assert_true(cache.get("a") == Some(1))
///   assert_true(cache.get("b") == None)
/// }
/// ```
pub fn[K : Hash + Eq, V] LruCache::get(self : LruCache[K, V], key : K) -> V? {
  match self.map.get(key) {
    Some(node) => {
      self.remove_node(node)
      self.push_tail(node)
      Some(node.value)
    }
    None => None
  }
}

///|
/// Inserts or updates a key-value pair in the cache. Evicts the least recently used item if capacity is exceeded.
///
/// # Example
/// ```mbt check
/// test {
///   let cache = LruCache::new(2)
///   cache.set("a", 1)
///   cache.set("b", 2)
///   cache.set("c", 3) // Evicts "a"
///   assert_true(cache.get("a") == None)
///   assert_true(cache.get("b") == Some(2))
///   assert_true(cache.get("c") == Some(3))
/// }
/// ```
pub fn[K : Hash + Eq, V] LruCache::set(
  self : LruCache[K, V],
  key : K,
  value : V,
) -> Unit {
  match self.map.get(key) {
    Some(node) => {
      node.value = value
      self.remove_node(node)
      self.push_tail(node)
    }
    None => {
      if self.map.length() >= self.capacity {
        match self.head {
          Some(h) => {
            self.remove_node(h)
            self.map.remove(h.key)
          }
          None => ()
        }
      }
      let node = { key, value, prev: None, next: None }
      self.map.set(key, node)
      self.push_tail(node)
    }
  }
}

///|
/// Removes a key from the cache, returning its value if it was present.
///
/// # Example
/// ```mbt check
/// test {
///   let cache = LruCache::new(2)
///   cache.set("a", 1)
///   assert_true(cache.remove("a") == Some(1))
///   assert_true(cache.get("a") == None)
/// }
/// ```
pub fn[K : Hash + Eq, V] LruCache::remove(self : LruCache[K, V], key : K) -> V? {
  match self.map.get(key) {
    Some(node) => {
      self.remove_node(node)
      self.map.remove(key)
      Some(node.value)
    }
    None => None
  }
}

///|
/// Clears all items from the cache.
///
/// # Example
/// ```mbt check
/// test {
///   let cache = LruCache::new(2)
///   cache.set("a", 1)
///   cache.clear()
///   assert_eq(cache.length(), 0)
/// }
/// ```
pub fn[K, V] LruCache::clear(self : LruCache[K, V]) -> Unit {
  self.map.clear()
  self.head = None
  self.tail = None
}

///|
/// Returns the number of items currently in the cache.
pub fn[K, V] LruCache::length(self : LruCache[K, V]) -> Int {
  self.map.length()
}

///|
/// Returns true if the cache contains no elements.
pub fn[K, V] LruCache::is_empty(self : LruCache[K, V]) -> Bool {
  self.map.length() == 0
}

///|
/// Returns an iterator over the key-value pairs in the cache, from least recently used to most recently used.
pub fn[K, V] LruCache::iter(self : LruCache[K, V]) -> Iter[(K, V)] {
  let mut curr = self.head
  Iter::new(fn() {
    match curr {
      Some(node) => {
        curr = node.next
        Some((node.key, node.value))
      }
      None => None
    }
  })
}
