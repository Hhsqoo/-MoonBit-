///|
/// A `PriorityQueue` is a heap-based priority queue.
pub struct PriorityQueue[T] {
  data : Array[T]
  compare : (T, T) -> Int
} derive(Debug)

///|
/// Creates a new `PriorityQueue` with the given comparison function.
///
/// # Example
/// ```mbt check
/// test {
///   let pq : PriorityQueue[Int] = PriorityQueue::new(fn(a, b) { a - b })
///   assert_eq(pq.length(), 0)
/// }
/// ```
pub fn[T] PriorityQueue::new(compare : (T, T) -> Int) -> PriorityQueue[T] {
  { data: [], compare }
}

///|
/// Creates a new `PriorityQueue` for comparable elements (min-heap).
///
/// # Example
/// ```mbt check
/// test {
///   let pq : PriorityQueue[Int] = PriorityQueue::new_comparable()
///   pq.push(10)
///   pq.push(5)
///   assert_true(pq.peek() == Some(5))
/// }
/// ```
pub fn[T : Compare] PriorityQueue::new_comparable() -> PriorityQueue[T] {
  { data: [], compare: fn(a, b) { a.compare(b) } }
}

///|
fn[T] PriorityQueue::swap(self : PriorityQueue[T], i : Int, j : Int) -> Unit {
  let temp = self.data[i]
  self.data[i] = self.data[j]
  self.data[j] = temp
}

///|
fn[T] PriorityQueue::sift_up(self : PriorityQueue[T], index : Int) -> Unit {
  let mut child = index
  while child > 0 {
    let parent = (child - 1) / 2
    if (self.compare)(self.data[child], self.data[parent]) < 0 {
      self.swap(child, parent)
      child = parent
    } else {
      break
    }
  }
}

///|
fn[T] PriorityQueue::sift_down(self : PriorityQueue[T], index : Int) -> Unit {
  let mut parent = index
  let len = self.data.length()
  while parent * 2 + 1 < len {
    let left = parent * 2 + 1
    let right = left + 1
    let mut best = left
    if right < len && (self.compare)(self.data[right], self.data[left]) < 0 {
      best = right
    }
    if (self.compare)(self.data[best], self.data[parent]) < 0 {
      self.swap(parent, best)
      parent = best
    } else {
      break
    }
  }
}

///|
/// Pushes an element into the priority queue.
///
/// # Example
/// ```mbt check
/// test {
///   let pq = PriorityQueue::new_comparable()
///   pq.push(3)
///   pq.push(1)
///   pq.push(2)
///   assert_true(pq.peek() == Some(1))
/// }
/// ```
pub fn[T] PriorityQueue::push(self : PriorityQueue[T], value : T) -> Unit {
  self.data.push(value)
  self.sift_up(self.data.length() - 1)
}

///|
/// Pops the top element from the priority queue. Returns `None` if empty.
///
/// # Example
/// ```mbt check
/// test {
///   let pq = PriorityQueue::new_comparable()
///   pq.push(3)
///   pq.push(1)
///   assert_true(pq.pop() == Some(1))
///   assert_true(pq.pop() == Some(3))
///   assert_true(pq.pop() == None)
/// }
/// ```
pub fn[T] PriorityQueue::pop(self : PriorityQueue[T]) -> T? {
  let len = self.data.length()
  if len == 0 {
    None
  } else {
    self.swap(0, len - 1)
    let val = self.data.pop()
    if self.data.length() > 0 {
      self.sift_down(0)
    }
    val
  }
}

///|
/// Returns the top element of the priority queue without removing it.
pub fn[T] PriorityQueue::peek(self : PriorityQueue[T]) -> T? {
  if self.data.length() == 0 {
    None
  } else {
    Some(self.data[0])
  }
}

///|
/// Returns the number of elements in the priority queue.
pub fn[T] PriorityQueue::length(self : PriorityQueue[T]) -> Int {
  self.data.length()
}

///|
/// Returns true if the priority queue contains no elements.
pub fn[T] PriorityQueue::is_empty(self : PriorityQueue[T]) -> Bool {
  self.data.length() == 0
}

///|
/// Clears the priority queue.
pub fn[T] PriorityQueue::clear(self : PriorityQueue[T]) -> Unit {
  self.data.clear()
}

///|
/// Returns an iterator over the elements in the priority queue in heap order.
pub fn[T] PriorityQueue::iter(self : PriorityQueue[T]) -> Iter[T] {
  self.data.iter()
}
