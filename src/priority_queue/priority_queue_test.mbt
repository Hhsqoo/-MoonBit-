///|
test "priority_queue min-heap push and pop" {
  let pq = @priority_queue.PriorityQueue::new_comparable()
  pq.push(10)
  pq.push(3)
  pq.push(7)
  pq.push(1)

  debug_inspect(pq.peek(), content="Some(1)")
  debug_inspect(pq.pop(), content="Some(1)")
  debug_inspect(pq.pop(), content="Some(3)")
  debug_inspect(pq.pop(), content="Some(7)")
  debug_inspect(pq.pop(), content="Some(10)")
  debug_inspect(pq.pop(), content="None")
}

///|
test "priority_queue max-heap custom comparator" {
  // Use reverse subtraction to achieve max-heap sorting for integers
  let pq = @priority_queue.PriorityQueue::new(fn(a : Int, b : Int) { b - a })
  pq.push(10)
  pq.push(3)
  pq.push(7)
  pq.push(1)

  debug_inspect(pq.peek(), content="Some(10)")
  debug_inspect(pq.pop(), content="Some(10)")
  debug_inspect(pq.pop(), content="Some(7)")
  debug_inspect(pq.pop(), content="Some(3)")
  debug_inspect(pq.pop(), content="Some(1)")
  debug_inspect(pq.pop(), content="None")
}

///|
test "priority_queue length and empty" {
  let pq = @priority_queue.PriorityQueue::new_comparable()
  debug_inspect(pq.is_empty(), content="true")
  pq.push(42)
  debug_inspect(pq.length(), content="1")
  pq.clear()
  debug_inspect(pq.length(), content="0")
  debug_inspect(pq.is_empty(), content="true")
}

///|
test "priority_queue iter" {
  let pq = @priority_queue.PriorityQueue::new_comparable()
  pq.push(3)
  pq.push(1)
  pq.push(2)

  // Under the min-heap structure, the root is always 1, 
  // and children can be [3, 2] or [2, 3] depending on the insert order.
  let elements = pq.iter().to_array()
  // Since 1 is top, children are in array slots 1 and 2
  debug_inspect(elements, content="[1, 3, 2]")
}

///|
test "priority_queue_empty_operations" {
  let pq : @priority_queue.PriorityQueue[Int] = @priority_queue.PriorityQueue::new_comparable()
  debug_inspect(pq.peek(), content="None")
  debug_inspect(pq.pop(), content="None")
  debug_inspect(pq.iter().to_array(), content="[]")
}

///|
test "priority_queue_duplicate_values" {
  let pq = @priority_queue.PriorityQueue::new_comparable()
  pq.push(2)
  pq.push(2)
  pq.push(1)
  debug_inspect(pq.pop(), content="Some(1)")
  debug_inspect(pq.pop(), content="Some(2)")
  debug_inspect(pq.pop(), content="Some(2)")
}
