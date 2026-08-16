///|
/// Returns all components in first-member order, with members in index order.
pub fn DisjointSet::components(self : DisjointSet) -> Array[Array[Int]] {
  let groups : Array[Array[Int]] = []
  let group_index : Map[Int, Int] = Default::default()
  for index in 0..<self.parent.length() {
    let root = self.root(index)
    match group_index.get(root) {
      Some(position) => groups[position].push(index)
      None => {
        group_index.set(root, groups.length())
        groups.push([index])
      }
    }
  }
  groups
}

///|
/// Returns the members of the component containing index.
pub fn DisjointSet::members(self : DisjointSet, index : Int) -> Array[Int]? {
  if !self.valid(index) {
    return None
  }
  let root = self.root(index)
  let result : Array[Int] = []
  for candidate in 0..<self.parent.length() {
    if self.root(candidate) == root {
      result.push(candidate)
    }
  }
  Some(result)
}
