///|
test "graph directed traversal and ordering" {
  let graph : Graph[String] = Graph::new(true)
  @test.assert_eq(graph.add_vertex("build"), true)
  @test.assert_eq(graph.add_vertex("test"), true)
  @test.assert_eq(graph.add_vertex("package"), true)
  @test.assert_eq(graph.add_vertex("build"), false)

  @test.assert_eq(graph.add_edge("build", "test"), true)
  @test.assert_eq(graph.add_edge("test", "package"), true)
  @test.assert_eq(graph.add_edge("build", "package"), true)
  @test.assert_eq(graph.add_edge("build", "package"), false)
  @test.assert_eq(graph.has_edge("build", "package"), true)
  @test.assert_eq(graph.neighbors("build"), ["test", "package"])
  @test.assert_eq(graph.bfs("build"), ["build", "test", "package"])
  @test.assert_eq(graph.dfs("build"), ["build", "test", "package"])
  @test.assert_eq(
    graph.shortest_path("build", "package"),
    Some(["build", "package"]),
  )
  @test.assert_eq(graph.shortest_path("package", "build"), None)
  @test.assert_eq(graph.vertex_count(), 3)
  @test.assert_eq(graph.edge_count(), 3)
  @test.assert_eq(graph.iter_edges().to_array(), [
    ("build", "test"),
    ("build", "package"),
    ("test", "package"),
  ])
}

///|
test "graph undirected removal and isolated vertices" {
  let graph : Graph[Int] = Graph::new(false)
  @test.assert_eq(graph.add_vertex(9), true)
  @test.assert_eq(graph.add_edge(1, 2), true)
  @test.assert_eq(graph.has_edge(1, 2), true)
  @test.assert_eq(graph.has_edge(2, 1), true)
  @test.assert_eq(graph.neighbors(2), [1])
  @test.assert_eq(graph.remove_edge(1, 2), true)
  @test.assert_eq(graph.has_edge(2, 1), false)
  @test.assert_eq(graph.remove_edge(1, 2), false)
  @test.assert_eq(graph.remove_vertex(9), true)
  @test.assert_eq(graph.remove_vertex(9), false)
  @test.assert_eq(graph.vertex_count(), 2)
  @test.assert_eq(graph.edge_count(), 0)
  @test.assert_eq(graph.iter_edges().to_array(), [])
}

///|
test "graph topological sort and cycle detection" {
  let graph : Graph[String] = Graph::new(true)
  let _ = graph.add_edge("parse", "typecheck")
  let _ = graph.add_edge("typecheck", "codegen")
  let _ = graph.add_edge("parse", "codegen")
  @test.assert_eq(graph.has_cycle(), false)
  @test.assert_eq(graph.topological_sort() is Ok(_), true)

  let cyclic : Graph[Int] = Graph::new(true)
  let _ = cyclic.add_edge(1, 2)
  let _ = cyclic.add_edge(2, 1)
  @test.assert_eq(cyclic.has_cycle(), true)
  @test.assert_eq(cyclic.topological_sort() is Err(_), true)
}

///|
test "graph empty and self loop behavior" {
  let graph : Graph[Int] = Graph::new(false)
  @test.assert_eq(graph.is_directed(), false)
  @test.assert_eq(graph.bfs(1), [])
  @test.assert_eq(graph.dfs(1), [])
  @test.assert_eq(graph.neighbors(1), [])
  @test.assert_eq(graph.add_edge(4, 4), true)
  @test.assert_eq(graph.edge_count(), 1)
  @test.assert_eq(graph.has_cycle(), true)
  @test.assert_eq(graph.iter_edges().to_array(), [(4, 4)])
  @test.assert_eq(graph.remove_vertex(4), true)
  @test.assert_eq(graph.edge_count(), 0)
}

///|
test "graph queries reverse and components" {
  let graph : Graph[Int] = Graph::new(true)
  let _ = graph.add_edge(1, 2)
  let _ = graph.add_edge(2, 3)
  let _ = graph.add_vertex(8)
  @test.assert_eq(graph.out_degree(1), 1)
  @test.assert_eq(graph.in_degree(2), 1)
  @test.assert_eq(graph.degree(2), 1)
  @test.assert_eq(graph.connected_components(), [[1, 2, 3], [8]])
  let reversed = graph.reverse()
  @test.assert_eq(reversed.neighbors(2), [1])
  @test.assert_eq(reversed.neighbors(3), [2])
  graph.clear()
  @test.assert_eq(graph.is_empty(), true)
  @test.assert_eq(graph.vertex_count(), 0)
}

///|
test "graph directed vertex removal counts incoming and outgoing edges" {
  let graph : Graph[Int] = Graph::new(true)
  let _ = graph.add_edge(1, 2)
  let _ = graph.add_edge(2, 1)
  let _ = graph.add_edge(3, 1)
  let _ = graph.add_edge(1, 1)
  @test.assert_eq(graph.edge_count(), 4)
  @test.assert_eq(graph.remove_vertex(1), true)
  @test.assert_eq(graph.edge_count(), 0)
  @test.assert_eq(graph.vertices().to_array(), [2, 3])
  @test.assert_eq(graph.iter_edges().to_array(), [])
}
