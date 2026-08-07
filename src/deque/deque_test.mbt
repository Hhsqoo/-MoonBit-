///|
test "deque_empty_state" {
  let deque : Deque[Int] = Deque::new(2)
  @test.assert_eq(deque.length(), 0)
  @test.assert_eq(deque.is_empty(), true)
  @test.assert_eq(deque.front(), None)
  @test.assert_eq(deque.back(), None)
  @test.assert_eq(deque.pop_front(), None)
  @test.assert_eq(deque.pop_back(), None)
}

///|
test "deque_push_and_iter_order" {
  let deque : Deque[String] = Deque::new(2)
  deque.push_back("b")
  deque.push_front("a")
  deque.push_back("c")
  @test.assert_eq(deque.length(), 3)
  @test.assert_eq(deque.front(), Some("a"))
  @test.assert_eq(deque.back(), Some("c"))
  @test.assert_eq(deque.to_array(), ["a", "b", "c"])
}

///|
test "deque_grows_and_reuses_slots" {
  let deque : Deque[Int] = Deque::new(1)
  for i in 0..<8 {
    deque.push_back(i)
  }
  @test.assert_eq(deque.pop_front(), Some(0))
  @test.assert_eq(deque.pop_front(), Some(1))
  deque.push_front(10)
  deque.push_back(11)
  @test.assert_eq(deque.to_array(), [10, 2, 3, 4, 5, 6, 7, 11])
}

///|
test "deque_pop_both_ends" {
  let deque : Deque[Int] = Deque::new(4)
  deque.push_back(1)
  deque.push_back(2)
  deque.push_back(3)
  @test.assert_eq(deque.pop_back(), Some(3))
  @test.assert_eq(deque.pop_front(), Some(1))
  @test.assert_eq(deque.pop_back(), Some(2))
  @test.assert_eq(deque.is_empty(), true)
}

///|
test "deque_clear" {
  let deque : Deque[Int] = Deque::new(2)
  deque.push_front(1)
  deque.push_front(2)
  deque.clear()
  @test.assert_eq(deque.length(), 0)
  @test.assert_eq(deque.to_array(), [])
}
