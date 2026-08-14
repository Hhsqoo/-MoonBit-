///|
test "disjoint set initializes independent components" {
  let sets = DisjointSet::new(5)
  @test.assert_eq(sets.len(), 5)
  @test.assert_eq(sets.is_empty(), false)
  @test.assert_eq(sets.component_count(), 5)
  @test.assert_eq(sets.connected(0, 1), false)
  @test.assert_eq(sets.component_size(3), Some(1))
  @test.assert_eq(sets.components(), [[0], [1], [2], [3], [4]])
}

///|
test "disjoint set unions use connectivity and component sizes" {
  let sets = DisjointSet::new(7)
  @test.assert_eq(sets.union(0, 1), true)
  @test.assert_eq(sets.union(1, 2), true)
  @test.assert_eq(sets.union(0, 2), false)
  @test.assert_eq(sets.connected(0, 2), true)
  @test.assert_eq(sets.connected(0, 3), false)
  @test.assert_eq(sets.component_size(1), Some(3))
  @test.assert_eq(sets.component_count(), 5)
  @test.assert_eq(sets.components(), [[0, 1, 2], [3], [4], [5], [6]])
}

///|
test "disjoint set invalid indices are safe" {
  let sets = DisjointSet::new(2)
  @test.assert_eq(sets.find(-1), None)
  @test.assert_eq(sets.find(2), None)
  @test.assert_eq(sets.connected(-1, 0), false)
  @test.assert_eq(sets.union(0, 2), false)
  @test.assert_eq(sets.component_size(10), None)
  @test.assert_eq(DisjointSet::new(-4).is_empty(), true)
}

///|
test "disjoint set reset and member queries" {
  let sets = DisjointSet::new(6)
  let _ = sets.union(0, 1)
  let _ = sets.union(1, 2)
  let _ = sets.union(4, 5)
  @test.assert_eq(sets.members(1), Some([0, 1, 2]))
  @test.assert_eq(sets.members(3), Some([3]))
  @test.assert_eq(sets.members(-1), None)
  @test.assert_eq(sets.representatives(), [0, 0, 0, 3, 4, 4])
  sets.reset()
  @test.assert_eq(sets.component_count(), 6)
  @test.assert_eq(sets.components(), [[0], [1], [2], [3], [4], [5]])
}
