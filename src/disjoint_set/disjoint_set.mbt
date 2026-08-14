///|
/// A union-find structure for a fixed integer domain 0..<size.
///
/// DisjointSet uses path compression and union by rank. Successful unions are
/// nearly constant amortized time, while component enumeration is O(n).
pub struct DisjointSet {
  parent : Array[Int]
  rank : Array[Int]
  sizes : Array[Int]
  mut components_total : Int
} derive(Debug)

///|
/// Creates singleton components for indices 0 through size - 1.
/// Negative sizes are normalized to zero.
pub fn DisjointSet::new(size : Int) -> DisjointSet {
  let normalized = if size < 0 { 0 } else { size }
  let parent = Array::makei(normalized, fn(i) { i })
  {
    parent,
    rank: Array::make(normalized, 0),
    sizes: Array::make(normalized, 1),
    components_total: normalized,
  }
}

///|
/// Returns the number of elements in the domain.
pub fn DisjointSet::len(self : DisjointSet) -> Int {
  self.parent.length()
}

///|
/// Returns whether the domain is empty.
pub fn DisjointSet::is_empty(self : DisjointSet) -> Bool {
  self.parent.is_empty()
}

///|
fn DisjointSet::valid(self : DisjointSet, index : Int) -> Bool {
  index >= 0 && index < self.parent.length()
}

///|
fn DisjointSet::root(self : DisjointSet, index : Int) -> Int {
  let mut root = index
  while self.parent[root] != root {
    root = self.parent[root]
  }
  let mut current = index
  while self.parent[current] != current {
    let next = self.parent[current]
    self.parent[current] = root
    current = next
  }
  root
}

///|
/// Finds the representative of an element, or None for an invalid index.
pub fn DisjointSet::find(self : DisjointSet, index : Int) -> Int? {
  if self.valid(index) {
    Some(self.root(index))
  } else {
    None
  }
}

///|
/// Returns whether two valid elements belong to the same component.
pub fn DisjointSet::connected(
  self : DisjointSet,
  left : Int,
  right : Int,
) -> Bool {
  match (self.find(left), self.find(right)) {
    (Some(a), Some(b)) => a == b
    _ => false
  }
}

///|
/// Merges two components and returns true only when they were separate.
pub fn DisjointSet::union(self : DisjointSet, left : Int, right : Int) -> Bool {
  if !self.valid(left) || !self.valid(right) {
    return false
  }
  let left_root = self.root(left)
  let right_root = self.root(right)
  if left_root == right_root {
    return false
  }
  let mut parent_root = left_root
  let mut child_root = right_root
  if self.rank[parent_root] < self.rank[child_root] {
    parent_root = right_root
    child_root = left_root
  }
  self.parent[child_root] = parent_root
  self.sizes[parent_root] += self.sizes[child_root]
  if self.rank[parent_root] == self.rank[child_root] {
    self.rank[parent_root] += 1
  }
  self.components_total -= 1
  true
}

///|
/// Returns the size of the component containing index.
pub fn DisjointSet::component_size(self : DisjointSet, index : Int) -> Int? {
  match self.find(index) {
    Some(root) => Some(self.sizes[root])
    None => None
  }
}

///|
/// Returns the current number of connected components.
pub fn DisjointSet::component_count(self : DisjointSet) -> Int {
  self.components_total
}

///|
/// Restores every element to its own singleton component.
pub fn DisjointSet::reset(self : DisjointSet) -> Unit {
  for i in 0..<self.parent.length() {
    self.parent[i] = i
    self.rank[i] = 0
    self.sizes[i] = 1
  }
  self.components_total = self.parent.length()
}

///|
/// Returns the root representative for every element in index order.
pub fn DisjointSet::representatives(self : DisjointSet) -> Array[Int] {
  let result : Array[Int] = []
  for i in 0..<self.parent.length() {
    result.push(self.root(i))
  }
  result
}
