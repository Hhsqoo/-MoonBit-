///|
struct Node[K, V] {
  mut key : K
  mut value : V
  mut height : Int
  mut left : Node[K, V]?
  mut right : Node[K, V]?
} derive(Debug)

///|
/// A `SortedMap` is a self-balancing AVL tree-based map that keeps keys sorted.
pub struct SortedMap[K, V] {
  mut root : Node[K, V]?
  mut size : Int
  compare : (K, K) -> Int
} derive(Debug)

///|
/// Creates a new `SortedMap` with a custom comparison function.
///
/// # Example
/// ```mbt check
/// test {
///   let map : SortedMap[Int, String] = SortedMap::new(fn(a, b) { a - b })
///   assert_eq(map.length(), 0)
/// }
/// ```
pub fn[K, V] SortedMap::new(compare : (K, K) -> Int) -> SortedMap[K, V] {
  { root: None, size: 0, compare }
}

///|
/// Creates a new `SortedMap` for comparable keys.
///
/// # Example
/// ```mbt check
/// test {
///   let map : SortedMap[String, Int] = SortedMap::new_comparable()
///   map.set("b", 2)
///   map.set("a", 1)
///   assert_true(map.get("a") == Some(1))
/// }
/// ```
pub fn[K : Compare, V] SortedMap::new_comparable() -> SortedMap[K, V] {
  { root: None, size: 0, compare: fn(a, b) { a.compare(b) } }
}

///|
fn[K, V] height(node : Node[K, V]?) -> Int {
  match node {
    Some(n) => n.height
    None => 0
  }
}

///|
fn[K, V] update_height(node : Node[K, V]) -> Unit {
  let lh = height(node.left)
  let rh = height(node.right)
  node.height = (if lh > rh { lh } else { rh }) + 1
}

///|
fn[K, V] balance_factor(node : Node[K, V]) -> Int {
  height(node.left) - height(node.right)
}

///|
fn[K, V] rotate_right(y : Node[K, V]) -> Node[K, V] {
  match y.left {
    Some(x) => {
      let t2 = x.right
      x.right = Some(y)
      y.left = t2
      update_height(y)
      update_height(x)
      x
    }
    None => y
  }
}

///|
fn[K, V] rotate_left(x : Node[K, V]) -> Node[K, V] {
  match x.right {
    Some(y) => {
      let t2 = y.left
      y.left = Some(x)
      x.right = t2
      update_height(x)
      update_height(y)
      y
    }
    None => x
  }
}

///|
fn[K, V] balance(node : Node[K, V]) -> Node[K, V] {
  update_height(node)
  let bf = balance_factor(node)
  if bf > 1 {
    match node.left {
      Some(l) => {
        if balance_factor(l) < 0 {
          node.left = Some(rotate_left(l))
        }
        rotate_right(node)
      }
      None => node
    }
  } else if bf < -1 {
    match node.right {
      Some(r) => {
        if balance_factor(r) > 0 {
          node.right = Some(rotate_right(r))
        }
        rotate_left(node)
      }
      None => node
    }
  } else {
    node
  }
}

///|
fn[K, V] insert_node(
  node : Node[K, V]?,
  key : K,
  value : V,
  compare : (K, K) -> Int,
) -> (Node[K, V], Bool) {
  match node {
    None => ({ key, value, height: 1, left: None, right: None }, true)
    Some(n) => {
      let cmp = compare(key, n.key)
      if cmp < 0 {
        let (new_left, inserted) = insert_node(n.left, key, value, compare)
        n.left = Some(new_left)
        (balance(n), inserted)
      } else if cmp > 0 {
        let (new_right, inserted) = insert_node(n.right, key, value, compare)
        n.right = Some(new_right)
        (balance(n), inserted)
      } else {
        n.value = value
        (n, false)
      }
    }
  }
}

///|
fn[K, V] min_value_node(node : Node[K, V]) -> Node[K, V] {
  match node.left {
    Some(l) => min_value_node(l)
    None => node
  }
}

///|
fn[K, V] remove_node(
  node : Node[K, V]?,
  key : K,
  compare : (K, K) -> Int,
) -> (Node[K, V]?, V?) {
  match node {
    None => (None, None)
    Some(n) => {
      let cmp = compare(key, n.key)
      if cmp < 0 {
        let (new_left, val) = remove_node(n.left, key, compare)
        n.left = new_left
        let balanced = balance(n)
        (Some(balanced), val)
      } else if cmp > 0 {
        let (new_right, val) = remove_node(n.right, key, compare)
        n.right = new_right
        let balanced = balance(n)
        (Some(balanced), val)
      } else {
        let old_val = n.value
        match (n.left, n.right) {
          (None, None) => (None, Some(old_val))
          (Some(l), None) => (Some(l), Some(old_val))
          (None, Some(r)) => (Some(r), Some(old_val))
          (Some(_), Some(r)) => {
            let min_node = min_value_node(r)
            n.key = min_node.key
            n.value = min_node.value
            let (new_right, _) = remove_node(n.right, min_node.key, compare)
            n.right = new_right
            let balanced = balance(n)
            (Some(balanced), Some(old_val))
          }
        }
      }
    }
  }
}

///|
fn[K, V] find_node(node : Node[K, V]?, key : K, compare : (K, K) -> Int) -> V? {
  match node {
    None => None
    Some(n) => {
      let cmp = compare(key, n.key)
      if cmp < 0 {
        find_node(n.left, key, compare)
      } else if cmp > 0 {
        find_node(n.right, key, compare)
      } else {
        Some(n.value)
      }
    }
  }
}

///|
/// Inserts or updates a key-value pair in the map.
///
/// # Example
/// ```mbt check
/// test {
///   let map = SortedMap::new_comparable()
///   map.set("a", 1)
///   assert_true(map.get("a") == Some(1))
/// }
/// ```
pub fn[K, V] SortedMap::set(self : SortedMap[K, V], key : K, value : V) -> Unit {
  let (new_root, inserted) = insert_node(self.root, key, value, self.compare)
  self.root = Some(new_root)
  if inserted {
    self.size += 1
  }
}

///|
/// Gets the value associated with the given key.
pub fn[K, V] SortedMap::get(self : SortedMap[K, V], key : K) -> V? {
  find_node(self.root, key, self.compare)
}

///|
/// Removes the key-value pair associated with the given key. Returns the value if it was present.
///
/// # Example
/// ```mbt check
/// test {
///   let map = SortedMap::new_comparable()
///   map.set("a", 1)
///   assert_true(map.remove("a") == Some(1))
///   assert_true(map.get("a") == None)
/// }
/// ```
pub fn[K, V] SortedMap::remove(self : SortedMap[K, V], key : K) -> V? {
  let (new_root, val) = remove_node(self.root, key, self.compare)
  self.root = new_root
  match val {
    Some(_) => {
      self.size -= 1
      val
    }
    None => None
  }
}

///|
/// Returns true if the map contains the given key.
pub fn[K, V] SortedMap::contains_key(self : SortedMap[K, V], key : K) -> Bool {
  match self.get(key) {
    Some(_) => true
    None => false
  }
}

///|
/// Returns the number of elements in the map.
pub fn[K, V] SortedMap::length(self : SortedMap[K, V]) -> Int {
  self.size
}

///|
/// Returns true if the map is empty.
pub fn[K, V] SortedMap::is_empty(self : SortedMap[K, V]) -> Bool {
  self.size == 0
}

///|
/// Clears the map.
pub fn[K, V] SortedMap::clear(self : SortedMap[K, V]) -> Unit {
  self.root = None
  self.size = 0
}

///|
/// Returns an iterator over key-value pairs sorted by key.
pub fn[K, V] SortedMap::iter(self : SortedMap[K, V]) -> Iter[(K, V)] {
  let arr = []
  fn in_order(node : Node[K, V]?) {
    match node {
      Some(n) => {
        in_order(n.left)
        arr.push((n.key, n.value))
        in_order(n.right)
      }
      None => ()
    }
  }
  in_order(self.root)
  arr.iter()
}
