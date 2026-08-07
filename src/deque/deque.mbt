///|
/// A growable double-ended queue backed by a circular buffer.
pub struct Deque[T] {
  mut data : Array[T?]
  mut head : Int
  mut size : Int
} derive(Debug)

///|
/// Creates an empty deque. Non-positive capacities are normalized to one.
pub fn[T] Deque::new(capacity : Int) -> Deque[T] {
  let normalized = if capacity <= 0 { 1 } else { capacity }
  { data: Array::make(normalized, None), head: 0, size: 0 }
}

///|
fn[T] Deque::ensure_capacity(self : Deque[T]) -> Unit {
  if self.size == self.data.length() {
    let old_capacity = self.data.length()
    let new_data = Array::make(old_capacity * 2, None)
    for i in 0..<self.size {
      let old_index = (self.head + i) % old_capacity
      new_data[i] = self.data[old_index]
    }
    self.data = new_data
    self.head = 0
  }
}

///|
/// Adds an element to the back of the deque.
pub fn[T] Deque::push_back(self : Deque[T], value : T) -> Unit {
  self.ensure_capacity()
  let index = (self.head + self.size) % self.data.length()
  self.data[index] = Some(value)
  self.size += 1
}

///|
/// Adds an element to the front of the deque.
pub fn[T] Deque::push_front(self : Deque[T], value : T) -> Unit {
  self.ensure_capacity()
  self.head = (self.head + self.data.length() - 1) % self.data.length()
  self.data[self.head] = Some(value)
  self.size += 1
}

///|
/// Removes and returns the least recently front element.
pub fn[T] Deque::pop_front(self : Deque[T]) -> T? {
  if self.size == 0 {
    return None
  }
  let value = self.data[self.head]
  self.data[self.head] = None
  self.head = (self.head + 1) % self.data.length()
  self.size -= 1
  if self.size == 0 {
    self.head = 0
  }
  value
}

///|
/// Removes and returns the back element.
pub fn[T] Deque::pop_back(self : Deque[T]) -> T? {
  if self.size == 0 {
    return None
  }
  let index = (self.head + self.size - 1) % self.data.length()
  let value = self.data[index]
  self.data[index] = None
  self.size -= 1
  if self.size == 0 {
    self.head = 0
  }
  value
}

///|
/// Returns the front element without removing it.
pub fn[T] Deque::front(self : Deque[T]) -> T? {
  if self.size == 0 {
    None
  } else {
    self.data[self.head]
  }
}

///|
/// Returns the back element without removing it.
pub fn[T] Deque::back(self : Deque[T]) -> T? {
  if self.size == 0 {
    None
  } else {
    let index = (self.head + self.size - 1) % self.data.length()
    self.data[index]
  }
}

///|
/// Returns the number of elements in the deque.
pub fn[T] Deque::length(self : Deque[T]) -> Int {
  self.size
}

///|
/// Returns whether the deque contains no elements.
pub fn[T] Deque::is_empty(self : Deque[T]) -> Bool {
  self.size == 0
}

///|
/// Removes every element while retaining the allocated buffer.
pub fn[T] Deque::clear(self : Deque[T]) -> Unit {
  for i in 0..<self.data.length() {
    self.data[i] = None
  }
  self.head = 0
  self.size = 0
}

///|
/// Iterates from front to back.
pub fn[T] Deque::iter(self : Deque[T]) -> Iter[T] {
  let mut offset = 0
  Iter::new(fn() {
    if offset >= self.size {
      None
    } else {
      let index = (self.head + offset) % self.data.length()
      offset += 1
      self.data[index]
    }
  })
}

///|
/// Copies the deque into an array from front to back.
pub fn[T] Deque::to_array(self : Deque[T]) -> Array[T] {
  self.iter().to_array()
}

///|
pub impl[T : Eq] Eq for Deque[T] with fn equal(
  self : Deque[T],
  other : Deque[T],
) -> Bool {
  self.to_array() == other.to_array()
}

///|
pub impl[T : ToJson] ToJson for Deque[T] with fn to_json(self : Deque[T]) -> Json {
  self.to_array().to_json()
}
