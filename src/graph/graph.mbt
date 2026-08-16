///|
/// A deterministic adjacency-list graph.
///
/// Vertices retain insertion order, and duplicate edges are ignored. In an
/// undirected graph each edge is stored in both endpoint lists but counted
/// once. All mutation methods are O(degree(v)) or better, except vertex
/// removal which scans the vertex set.
pub struct Graph[K] {
  directed : Bool
  adjacency : Map[K, Array[K]]
  vertex_order : Array[K]
  mut edges : Int
} derive(Debug)

///|
/// Creates a graph. When directed is false, every edge is available in both
/// directions.
pub fn[K] Graph::new(directed : Bool) -> Graph[K] {
  { directed, adjacency: Default::default(), vertex_order: [], edges: 0 }
}

///|
/// Returns whether this graph treats edges as directed.
pub fn[K] Graph::is_directed(self : Graph[K]) -> Bool {
  self.directed
}

///|
/// Adds a vertex and returns false when it already exists.
pub fn[K : Hash + Eq] Graph::add_vertex(self : Graph[K], vertex : K) -> Bool {
  if self.adjacency.contains(vertex) {
    false
  } else {
    self.adjacency.set(vertex, [])
    self.vertex_order.push(vertex)
    true
  }
}

///|
/// Returns whether the graph contains vertex.
pub fn[K : Hash + Eq] Graph::contains_vertex(
  self : Graph[K],
  vertex : K,
) -> Bool {
  self.adjacency.contains(vertex)
}

///|
/// Returns the number of vertices.
pub fn[K] Graph::vertex_count(self : Graph[K]) -> Int {
  self.vertex_order.length()
}

///|
/// Returns whether the graph contains no vertices.
pub fn[K] Graph::is_empty(self : Graph[K]) -> Bool {
  self.vertex_order.is_empty()
}

///|
/// Returns the number of logical edges.
pub fn[K] Graph::edge_count(self : Graph[K]) -> Int {
  self.edges
}

///|
/// Adds an edge, inserting missing endpoints. Returns false for a duplicate.
pub fn[K : Hash + Eq] Graph::add_edge(
  self : Graph[K],
  from : K,
  to : K,
) -> Bool {
  if !self.contains_vertex(from) {
    ignore(self.add_vertex(from))
  }
  if !self.contains_vertex(to) {
    ignore(self.add_vertex(to))
  }
  if self.has_edge(from, to) {
    false
  } else {
    match self.adjacency.get(from) {
      Some(neighbors) => neighbors.push(to)
      None => ()
    }
    if !self.directed && from != to {
      match self.adjacency.get(to) {
        Some(neighbors) => neighbors.push(from)
        None => ()
      }
    }
    self.edges += 1
    true
  }
}

///|
/// Returns whether an edge exists from from to to.
pub fn[K : Hash + Eq] Graph::has_edge(
  self : Graph[K],
  from : K,
  to : K,
) -> Bool {
  match self.adjacency.get(from) {
    Some(neighbors) => neighbors.contains(to)
    None => false
  }
}

///|
fn[K : Eq] remove_neighbor(neighbors : Array[K], vertex : K) -> Bool {
  for i in 0..<neighbors.length() {
    if neighbors[i] == vertex {
      ignore(neighbors.remove(i))
      return true
    }
  }
  false
}

///|
/// Removes one logical edge and returns whether it existed.
pub fn[K : Hash + Eq] Graph::remove_edge(
  self : Graph[K],
  from : K,
  to : K,
) -> Bool {
  let removed = match self.adjacency.get(from) {
    Some(neighbors) => remove_neighbor(neighbors, to)
    None => false
  }
  if !removed {
    false
  } else {
    if !self.directed && from != to {
      match self.adjacency.get(to) {
        Some(neighbors) => ignore(remove_neighbor(neighbors, from))
        None => ()
      }
    }
    self.edges -= 1
    true
  }
}

///|
/// Returns a copy of the outgoing neighbors in insertion order.
pub fn[K : Hash + Eq] Graph::neighbors(self : Graph[K], vertex : K) -> Array[K] {
  match self.adjacency.get(vertex) {
    Some(neighbors) => neighbors.copy()
    None => []
  }
}

///|
/// Returns vertices in insertion order.
pub fn[K] Graph::vertices(self : Graph[K]) -> Iter[K] {
  self.vertex_order.iter()
}

///|
/// Returns all logical edges in deterministic vertex and neighbor order.
pub fn[K : Hash + Eq] Graph::iter_edges(self : Graph[K]) -> Iter[(K, K)] {
  let result : Array[(K, K)] = []
  let seen : Map[(K, K), Unit] = Default::default()
  for from in self.vertex_order {
    match self.adjacency.get(from) {
      Some(neighbors) =>
        for to in neighbors {
          if self.directed || !seen.contains((to, from)) {
            result.push((from, to))
            seen.set((from, to), ())
          }
        }
      None => ()
    }
  }
  result.iter()
}

///|
/// Removes a vertex and all incident edges.
pub fn[K : Hash + Eq] Graph::remove_vertex(self : Graph[K], vertex : K) -> Bool {
  let outgoing = match self.adjacency.get(vertex) {
    Some(neighbors) => neighbors.length()
    None => return false
  }
  let self_loop = self.has_edge(vertex, vertex)
  self.adjacency.remove(vertex)
  for i in 0..<self.vertex_order.length() {
    if self.vertex_order[i] == vertex {
      ignore(self.vertex_order.remove(i))
      break
    }
  }
  if self.directed {
    self.edges -= outgoing
    for other in self.vertex_order {
      match self.adjacency.get(other) {
        Some(neighbors) =>
          if remove_neighbor(neighbors, vertex) {
            self.edges -= 1
          }
        None => ()
      }
    }
  } else {
    if self_loop {
      self.edges -= 1
    }
    for other in self.vertex_order {
      match self.adjacency.get(other) {
        Some(neighbors) =>
          if remove_neighbor(neighbors, vertex) {
            self.edges -= 1
          }
        None => ()
      }
    }
  }
  true
}
