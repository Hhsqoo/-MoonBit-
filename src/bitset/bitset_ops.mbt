/// Clears the bit at `index`, setting it to false.
pub fn BitSet::clear(self : BitSet, index : Int) -> Unit {
  let array_index = index / 32
  if array_index < self.data.length() {
    let bit_offset = index % 32
    self.data[array_index] = self.data[array_index] & (1 << bit_offset).lnot()
  }
}

/// Flips the bit at `index`.
pub fn BitSet::flip(self : BitSet, index : Int) -> Unit {
  self.ensure_capacity(index)
  let array_index = index / 32
  let bit_offset = index % 32
  self.data[array_index] = self.data[array_index] ^ (1 << bit_offset)
}

/// Performs a bitwise OR operation with another BitSet.
pub fn BitSet::union(self : BitSet, other : BitSet) -> Unit {
  if other.data.length() > self.data.length() {
    self.ensure_capacity(other.data.length() * 32 - 1)
  }
  for i = 0; i < other.data.length(); i = i + 1 {
    self.data[i] = self.data[i] | other.data[i]
  }
}

/// Performs a bitwise AND operation with another BitSet.
pub fn BitSet::intersection(self : BitSet, other : BitSet) -> Unit {
  let min_len = if self.data.length() < other.data.length() {
    self.data.length()
  } else {
    other.data.length()
  }
  for i = 0; i < min_len; i = i + 1 {
    self.data[i] = self.data[i] & other.data[i]
  }
  for i = min_len; i < self.data.length(); i = i + 1 {
    self.data[i] = 0
  }
}

/// Checks if all bits are 0.
pub fn BitSet::is_empty(self : BitSet) -> Bool {
  for i = 0; i < self.data.length(); i = i + 1 {
    if self.data[i] != 0 {
      return false
    }
  }
  true
}
