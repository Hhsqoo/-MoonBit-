///|
test "bitset_basic" {
  let bs = BitSet::new()
  @test.assert_eq(bs.get(0), false)
  bs.set(0)
  @test.assert_eq(bs.get(0), true)
  @test.assert_eq(bs.get(1), false)

  bs.set(100)
  @test.assert_eq(bs.get(100), true)
  @test.assert_eq(bs.get(99), false)

  bs.clear(0)
  @test.assert_eq(bs.get(0), false)

  bs.flip(50)
  @test.assert_eq(bs.get(50), true)
  bs.flip(50)
  @test.assert_eq(bs.get(50), false)
}

///|
test "bitset_union_intersection" {
  let b1 = BitSet::new()
  let b2 = BitSet::new()

  b1.set(10)
  b1.set(20)

  b2.set(20)
  b2.set(30)

  b1.union(b2)
  @test.assert_eq(b1.get(10), true)
  @test.assert_eq(b1.get(20), true)
  @test.assert_eq(b1.get(30), true)
  @test.assert_eq(b1.get(40), false)

  let b3 = BitSet::new()
  b3.set(20)
  b3.set(40)

  b1.intersection(b3)
  @test.assert_eq(b1.get(10), false)
  @test.assert_eq(b1.get(20), true)
  @test.assert_eq(b1.get(30), false)
}

///|
test "bitset_extended_ops" {
  let b1 = BitSet::new()
  let b2 = BitSet::new()

  b1.set(10)
  b1.set(20)

  b2.set(20)
  b2.set(30)

  // Count
  @test.assert_eq(b1.count(), 2)

  // Difference
  b1.difference(b2)
  @test.assert_eq(b1.contains(10), true)
  @test.assert_eq(b1.contains(20), false)
  @test.assert_eq(b1.count(), 1)

  // Symmetric Difference
  let b3 = BitSet::new()
  b3.set(10)
  b3.set(20)
  let b4 = BitSet::new()
  b4.set(20)
  b4.set(30)
  b3.symmetric_difference(b4)
  @test.assert_eq(b3.contains(10), true)
  @test.assert_eq(b3.contains(20), false)
  @test.assert_eq(b3.contains(30), true)
  @test.assert_eq(b3.count(), 2)

  // Iter
  let items = b3.iter().to_array()
  @test.assert_eq(items, [10, 30])

  // Eq
  let b5 = BitSet::new()
  b5.set(10)
  b5.set(30)
  @test.assert_eq(b3, b5)

  // ToJson
  let json = b3.to_json()
  @test.assert_eq(json.stringify(), "[10,30]")
}

///|
test "bitset_ignores_negative_indices" {
  let bs = BitSet::new()
  bs.set(-1)
  bs.flip(-32)
  bs.clear(-1)
  @test.assert_eq(bs.is_empty(), true)
  @test.assert_eq(bs.get(-1), false)
  @test.assert_eq(bs.contains(-32), false)
}

///|
test "bitset_boundary_words" {
  let bs = BitSet::new()
  bs.set(31)
  bs.set(32)
  bs.set(63)
  @test.assert_eq(bs.count(), 3)
  @test.assert_eq(bs.iter().to_array(), [31, 32, 63])
  bs.clear(32)
  @test.assert_eq(bs.iter().to_array(), [31, 63])
}
