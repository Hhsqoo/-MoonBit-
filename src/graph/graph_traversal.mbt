///|
/// Visits reachable vertices breadth-first, preserving neighbor order.
pub fn[K : Hash + Eq] Graph::bfs(self : Graph[K], start : K) -> Array[K] {
  if !self.contains_vertex(start) {
    return []
  }
  let visited : Map[K, Unit] = Default::default()
  let queue : Array[K] = [start]
  let result : Array[K] = []
  visited.set(start, ())
  let mut head = 0
  while head < queue.length() {
    let current = queue[head]
    head += 1
    result.push(current)
    for neighbor in self.neighbors(current) {
      if !visited.contains(neighbor) {
        visited.set(neighbor, ())
        queue.push(neighbor)
      }
    }
  }
  result
}

///|
/// Visits reachable vertices depth-first, preserving neighbor order.
pub fn[K : Hash + Eq] Graph::dfs(self : Graph[K], start : K) -> Array[K] {
  if !self.contains_vertex(start) {
    return []
  }
  let visited : Map[K, Unit] = Default::default()
  let stack : Array[K] = [start]
  let result : Array[K] = []
  while !stack.is_empty() {
    let current = stack.pop().unwrap()
    if !visited.contains(current) {
      visited.set(current, ())
      result.push(current)
      let neighbors = self.neighbors(current)
      let mut i = neighbors.length()
      while i > 0 {
        i -= 1
        stack.push(neighbors[i])
      }
    }
  }
  result
}

///|
/// Returns a shortest unweighted path from start to goal, if one exists.
pub fn[K : Hash + Eq] Graph::shortest_path(
  self : Graph[K],
  start : K,
  goal : K,
) -> Array[K]? {
  if !self.contains_vertex(start) || !self.contains_vertex(goal) {
    return None
  }
  let visited : Map[K, Unit] = Default::default()
  let previous : Map[K, K] = Default::default()
  let queue : Array[K] = [start]
  visited.set(start, ())
  let mut head = 0
  while head < queue.length() {
    let current = queue[head]
    head += 1
    if current == goal {
      let reversed : Array[K] = [current]
      let mut cursor = current
      while cursor != start {
        match previous.get(cursor) {
          Some(parent) => {
            reversed.push(parent)
            cursor = parent
          }
          None => return None
        }
      }
      reversed.rev_in_place()
      return Some(reversed)
    }
    for neighbor in self.neighbors(current) {
      if !visited.contains(neighbor) {
        visited.set(neighbor, ())
        previous.set(neighbor, current)
        queue.push(neighbor)
      }
    }
  }
  None
}

///|
/// Returns whether the graph contains a cycle.
pub fn[K : Hash + Eq] Graph::has_cycle(self : Graph[K]) -> Bool {
  if self.directed {
    self.topological_sort() is Err(_)
  } else {
    let visited : Map[K, Unit] = Default::default()
    for start in self.vertex_order {
      if !visited.contains(start) {
        let stack : Array[(K, K?)] = [(start, None)]
        while !stack.is_empty() {
          let (current, parent) = stack.pop().unwrap()
          if visited.contains(current) {
            continue
          }
          visited.set(current, ())
          for neighbor in self.neighbors(current) {
            if neighbor == current {
              return true
            }
            if !visited.contains(neighbor) {
              stack.push((neighbor, Some(current)))
            } else if parent is Some(parent_vertex) && neighbor != parent_vertex {
              return true
            }
          }
        }
      }
    }
    false
  }
}

///|
/// Returns a deterministic topological order for a directed acyclic graph.
pub fn[K : Hash + Eq] Graph::topological_sort(
  self : Graph[K],
) -> Result[Array[K], String] {
  if !self.directed {
    return Err("topological sort requires a directed graph")
  }
  let indegree : Map[K, Int] = Default::default()
  for vertex in self.vertex_order {
    indegree.set(vertex, 0)
  }
  for from in self.vertex_order {
    for to in self.neighbors(from) {
      match indegree.get(to) {
        Some(value) => indegree.set(to, value + 1)
        None => ()
      }
    }
  }
  let queue : Array[K] = []
  for vertex in self.vertex_order {
    if indegree.get(vertex) == Some(0) {
      queue.push(vertex)
    }
  }
  let result : Array[K] = []
  let mut head = 0
  while head < queue.length() {
    let current = queue[head]
    head += 1
    result.push(current)
    for neighbor in self.neighbors(current) {
      match indegree.get(neighbor) {
        Some(value) => {
          let next = value - 1
          indegree.set(neighbor, next)
          if next == 0 {
            queue.push(neighbor)
          }
        }
        None => ()
      }
    }
  }
  if result.length() == self.vertex_count() {
    Ok(result)
  } else {
    Err("graph contains a cycle")
  }
}
