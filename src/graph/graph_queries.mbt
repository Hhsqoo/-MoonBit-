///|
/// Removes every vertex and edge while retaining the graph direction mode.
pub fn[K] Graph::clear(self : Graph[K]) -> Unit {
  self.adjacency.clear()
  self.vertex_order.clear()
  self.edges = 0
}

///|
/// Returns the number of outgoing edges from vertex.
pub fn[K : Hash + Eq] Graph::out_degree(self : Graph[K], vertex : K) -> Int {
  match self.adjacency.get(vertex) {
    Some(neighbors) => neighbors.length()
    None => 0
  }
}

///|
/// Returns the number of incoming edges to vertex.
pub fn[K : Hash + Eq] Graph::in_degree(self : Graph[K], vertex : K) -> Int {
  if !self.contains_vertex(vertex) {
    return 0
  }
  let mut degree = 0
  for from in self.vertex_order {
    if self.has_edge(from, vertex) {
      degree += 1
    }
  }
  degree
}

///|
/// Returns the degree of vertex. For directed graphs this is its out-degree.
pub fn[K : Hash + Eq] Graph::degree(self : Graph[K], vertex : K) -> Int {
  self.out_degree(vertex)
}

///|
/// Creates a graph with every directed edge reversed.
pub fn[K : Hash + Eq] Graph::reverse(self : Graph[K]) -> Graph[K] {
  let result : Graph[K] = Graph::new(self.directed)
  for vertex in self.vertex_order {
    ignore(result.add_vertex(vertex))
  }
  for edge in self.iter_edges() {
    let (from, to) = edge
    if self.directed {
      ignore(result.add_edge(to, from))
    } else {
      ignore(result.add_edge(from, to))
    }
  }
  result
}

///|
/// Returns the weakly connected components in deterministic order.
///
/// For directed graphs, edge direction is ignored while discovering
/// components. This is useful for dependency groups and network topology.
pub fn[K : Hash + Eq] Graph::connected_components(
  self : Graph[K],
) -> Array[Array[K]] {
  let result : Array[Array[K]] = []
  let visited : Map[K, Unit] = Default::default()
  for start in self.vertex_order {
    if !visited.contains(start) {
      let component : Array[K] = []
      let queue : Array[K] = [start]
      visited.set(start, ())
      let mut head = 0
      while head < queue.length() {
        let current = queue[head]
        head += 1
        component.push(current)
        for neighbor in self.neighbors(current) {
          if !visited.contains(neighbor) {
            visited.set(neighbor, ())
            queue.push(neighbor)
          }
        }
        for predecessor in self.vertex_order {
          if self.has_edge(predecessor, current) &&
            !visited.contains(predecessor) {
            visited.set(predecessor, ())
            queue.push(predecessor)
          }
        }
      }
      result.push(component)
    }
  }
  result
}
