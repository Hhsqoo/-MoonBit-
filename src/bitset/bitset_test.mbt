test "bitset_basic" {
  let bs = BitSet::new()
  assert_eq!(bs.get(0), false)
  bs.set(0)
  assert_eq!(bs.get(0), true)
  assert_eq!(bs.get(1), false)
  
  bs.set(100)
  assert_eq!(bs.get(100), true)
  assert_eq!(bs.get(99), false)
  
  bs.clear(0)
  assert_eq!(bs.get(0), false)
  
  bs.flip(50)
  assert_eq!(bs.get(50), true)
  bs.flip(50)
  assert_eq!(bs.get(50), false)
}

test "bitset_union_intersection" {
  let b1 = BitSet::new()
  let b2 = BitSet::new()
  
  b1.set(10)
  b1.set(20)
  
  b2.set(20)
  b2.set(30)
  
  b1.union(b2)
  assert_eq!(b1.get(10), true)
  assert_eq!(b1.get(20), true)
  assert_eq!(b1.get(30), true)
  assert_eq!(b1.get(40), false)
  
  let b3 = BitSet::new()
  b3.set(20)
  b3.set(40)
  
  b1.intersection(b3)
  assert_eq!(b1.get(10), false)
  assert_eq!(b1.get(20), true)
  assert_eq!(b1.get(30), false)
}
