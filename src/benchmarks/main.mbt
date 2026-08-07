///|
const WORKLOAD : Int = 100000

///|
fn benchmark_index_map(n : Int) -> UInt64 {
  let map : @indexmap.IndexMap[Int, Int] = @indexmap.IndexMap::new()
  let start = @env.now()
  for i in 0..<n {
    let _ = map.set(i, i * 2)
  }
  let mut checksum = 0
  for i in 0..<n {
    match map.get(i) {
      Some(value) => checksum += value
      None => ()
    }
  }
  let elapsed = @env.now() - start
  println(
    "indexmap workload=" +
    n.to_string() +
    " elapsed_ms=" +
    elapsed.to_string() +
    " checksum=" +
    checksum.to_string(),
  )
  elapsed
}

///|
fn benchmark_bitset(n : Int) -> UInt64 {
  let bits = @bitset.BitSet::new()
  let start = @env.now()
  for i in 0..<n {
    if i % 3 == 0 {
      bits.set(i)
    }
  }
  let mut checksum = 0
  for i in bits.iter() {
    checksum += i
  }
  let elapsed = @env.now() - start
  println(
    "bitset workload=" +
    n.to_string() +
    " elapsed_ms=" +
    elapsed.to_string() +
    " checksum=" +
    checksum.to_string(),
  )
  elapsed
}

///|
fn main {
  println("Moon Collections native benchmark")
  ignore(benchmark_index_map(WORKLOAD))
  ignore(benchmark_bitset(WORKLOAD))
}
