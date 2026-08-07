///|
/// A `BitSet` is a memory-efficient boolean array represented as an array of 32-bit integers.
pub struct BitSet {
  mut data : Array[Int]
} derive(Debug)

///|
/// Creates a new, empty BitSet.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   assert_eq(bs.contains(0), false)
/// }
/// ```
pub fn BitSet::new() -> BitSet {
  { data: [] }
}

///|
/// Creates a new BitSet with a specific capacity (in bits).
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::with_capacity(100)
///   assert_eq(bs.contains(50), false)
/// }
/// ```
pub fn BitSet::with_capacity(cap : Int) -> BitSet {
  let size = if cap <= 0 { 0 } else { (cap + 31) / 32 }
  { data: Array::make(size, 0) }
}

///|
/// Ensures the bitset can hold up to `bit_index`.
fn BitSet::ensure_capacity(self : BitSet, bit_index : Int) -> Unit {
  let required_size = (bit_index + 32) / 32
  if required_size > self.data.length() {
    let new_data = Array::make(required_size, 0)
    for i in 0..<self.data.length() {
      new_data[i] = self.data[i]
    }
    self.data = new_data
  }
}

///|
/// Sets the bit at `index` to true.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   bs.set(10)
///   assert_eq(bs.contains(10), true)
/// }
/// ```
pub fn BitSet::set(self : BitSet, index : Int) -> Unit {
  if index < 0 {
    return
  }
  self.ensure_capacity(index)
  let array_index = index / 32
  let bit_offset = index % 32
  self.data[array_index] = self.data[array_index] | (1 << bit_offset)
}

///|
/// Gets the value of the bit at `index`.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   bs.set(5)
///   assert_eq(bs.get(5), true)
///   assert_eq(bs.get(6), false)
/// }
/// ```
pub fn BitSet::get(self : BitSet, index : Int) -> Bool {
  if index < 0 {
    return false
  }
  let array_index = index / 32
  if array_index >= self.data.length() {
    return false
  }
  let bit_offset = index % 32
  (self.data[array_index] & (1 << bit_offset)) != 0
}

///|
/// Returns true if the bitset contains the bit at `index`.
/// Equivalent to `get(index)`.
///
/// # Example
/// ```mbt check
/// test {
///   let bs = BitSet::new()
///   bs.set(5)
///   assert_eq(bs.contains(5), true)
/// }
/// ```
pub fn BitSet::contains(self : BitSet, index : Int) -> Bool {
  self.get(index)
}
