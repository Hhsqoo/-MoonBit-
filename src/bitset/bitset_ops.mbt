///|
/// Clears the bit at `index`, setting it to false.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   bs.set(10)
///   bs.clear(10)
///   assert_eq(bs.contains(10), false)
/// }
/// ```
pub fn BitSet::clear(self : BitSet, index : Int) -> Unit {
  if index < 0 {
    return
  }
  let array_index = index / 32
  if array_index < self.data.length() {
    let bit_offset = index % 32
    self.data[array_index] = self.data[array_index] & (1 << bit_offset).lnot()
  }
}

///|
/// Flips the bit at `index`.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   bs.flip(5)
///   assert_eq(bs.contains(5), true)
///   bs.flip(5)
///   assert_eq(bs.contains(5), false)
/// }
/// ```
pub fn BitSet::flip(self : BitSet, index : Int) -> Unit {
  if index < 0 {
    return
  }
  self.ensure_capacity(index)
  let array_index = index / 32
  let bit_offset = index % 32
  self.data[array_index] = self.data[array_index] ^ (1 << bit_offset)
}

///|
/// Performs a bitwise OR operation with another BitSet.
///
/// # Example
/// ```mbt check
/// test {
///   let b1 = BitSet::new()
///   let b2 = BitSet::new()
///   b1.set(1)
///   b2.set(2)
///   b1.union(b2)
///   assert_eq(b1.contains(1), true)
///   assert_eq(b1.contains(2), true)
/// }
/// ```
pub fn BitSet::union(self : BitSet, other : BitSet) -> Unit {
  if other.data.length() > self.data.length() {
    self.ensure_capacity(other.data.length() * 32 - 1)
  }
  for i in 0..<other.data.length() {
    self.data[i] = self.data[i] | other.data[i]
  }
}

///|
/// Performs a bitwise AND operation with another BitSet.
///
/// # Example
/// ```mbt check
/// test {
///   let b1 = BitSet::new()
///   let b2 = BitSet::new()
///   b1.set(1)
///   b1.set(2)
///   b2.set(2)
///   b2.set(3)
///   b1.intersection(b2)
///   assert_eq(b1.contains(1), false)
///   assert_eq(b1.contains(2), true)
/// }
/// ```
pub fn BitSet::intersection(self : BitSet, other : BitSet) -> Unit {
  let min_len = if self.data.length() < other.data.length() {
    self.data.length()
  } else {
    other.data.length()
  }
  for i in 0..<min_len {
    self.data[i] = self.data[i] & other.data[i]
  }
  for i in min_len..<self.data.length() {
    self.data[i] = 0
  }
}

///|
/// Checks if all bits are 0.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   assert_eq(bs.is_empty(), true)
///   bs.set(10)
///   assert_eq(bs.is_empty(), false)
/// }
/// ```
pub fn BitSet::is_empty(self : BitSet) -> Bool {
  for i in 0..<self.data.length() {
    if self.data[i] != 0 {
      return false
    }
  }
  true
}

///|
/// Counts the number of set bits (true values) in the BitSet.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   bs.set(5)
///   bs.set(100)
///   assert_eq(bs.count(), 2)
/// }
/// ```
pub fn BitSet::count(self : BitSet) -> Int {
  let mut cnt = 0
  for i in 0..<self.data.length() {
    cnt += self.data[i].popcnt()
  }
  cnt
}

///|
/// Performs a bitwise difference (AND NOT) operation with another BitSet.
///
/// # Example
/// ```mbt check
/// test {
///   let b1 = BitSet::new()
///   let b2 = BitSet::new()
///   b1.set(1)
///   b1.set(2)
///   b2.set(2)
///   b1.difference(b2)
///   assert_eq(b1.contains(1), true)
///   assert_eq(b1.contains(2), false)
/// }
/// ```
pub fn BitSet::difference(self : BitSet, other : BitSet) -> Unit {
  let min_len = if self.data.length() < other.data.length() {
    self.data.length()
  } else {
    other.data.length()
  }
  for i in 0..<min_len {
    self.data[i] = self.data[i] & other.data[i].lnot()
  }
}

///|
/// Performs a bitwise symmetric difference (XOR) operation with another BitSet.
///
/// # Example
/// ```mbt check
/// test {
///   let b1 = BitSet::new()
///   let b2 = BitSet::new()
///   b1.set(1)
///   b1.set(2)
///   b2.set(2)
///   b2.set(3)
///   b1.symmetric_difference(b2)
///   assert_eq(b1.contains(1), true)
///   assert_eq(b1.contains(2), false)
///   assert_eq(b1.contains(3), true)
/// }
/// ```
pub fn BitSet::symmetric_difference(self : BitSet, other : BitSet) -> Unit {
  if other.data.length() > self.data.length() {
    self.ensure_capacity(other.data.length() * 32 - 1)
  }
  for i in 0..<other.data.length() {
    self.data[i] = self.data[i] ^ other.data[i]
  }
}

///|
/// Returns an iterator over all indices whose bits are set to true.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   bs.set(10)
///   bs.set(20)
///   let indices = bs.iter().to_array()
///   debug_inspect(indices, content="[10, 20]")
/// }
/// ```
pub fn BitSet::iter(self : BitSet) -> Iter[Int] {
  let mut index = 0
  let size = self.data.length() * 32
  Iter::new(fn() {
    while index < size {
      let current = index
      index += 1
      if self.contains(current) {
        return Some(current)
      }
    }
    None
  })
}

///|
pub impl Eq for BitSet with fn equal(self : BitSet, other : BitSet) -> Bool {
  let len1 = self.data.length()
  let len2 = other.data.length()
  let max_len = if len1 > len2 { len1 } else { len2 }
  for i in 0..<max_len {
    let val1 = if i < len1 { self.data[i] } else { 0 }
    let val2 = if i < len2 { other.data[i] } else { 0 }
    if val1 != val2 {
      return false
    }
  }
  true
}

///|
pub impl ToJson for BitSet with fn to_json(self : BitSet) -> Json {
  let arr = []
  let size = self.data.length() * 32
  for i in 0..<size {
    if self.contains(i) {
      arr.push(Json::number(i.to_double()))
    }
  }
  Json::array(arr)
}
