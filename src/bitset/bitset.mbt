/// A `BitSet` is a memory-efficient boolean array represented as an array of 32-bit integers.
pub struct BitSet {
  mut data : Array[Int]
}

/// Creates a new, empty BitSet.
pub fn BitSet::new() -> BitSet {
  { data: [] }
}

/// Creates a new BitSet with a specific capacity (in bits).
pub fn BitSet::with_capacity(cap : Int) -> BitSet {
  let size = (cap + 31) / 32
  { data: Array::make(size, 0) }
}

/// Ensures the bitset can hold up to `bit_index`.
fn ensure_capacity(self : BitSet, bit_index : Int) -> Unit {
  let required_size = (bit_index + 32) / 32
  if required_size > self.data.length() {
    let new_data = Array::make(required_size, 0)
    for i = 0; i < self.data.length(); i = i + 1 {
      new_data[i] = self.data[i]
    }
    self.data = new_data
  }
}

/// Sets the bit at `index` to true.
pub fn set(self : BitSet, index : Int) -> Unit {
  self.ensure_capacity(index)
  let array_index = index / 32
  let bit_offset = index % 32
  self.data[array_index] = self.data[array_index].lor(1.lsl(bit_offset))
}

/// Gets the value of the bit at `index`.
pub fn get(self : BitSet, index : Int) -> Bool {
  let array_index = index / 32
  if array_index >= self.data.length() {
    return false
  }
  let bit_offset = index % 32
  self.data[array_index].land(1.lsl(bit_offset)) != 0
}
