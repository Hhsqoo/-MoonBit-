# Performance Benchmarks

Moon-collections is designed with extreme performance in mind. Since MoonBit compiles to WebAssembly with high efficiency, our data structures ensure maximum throughput.

## IndexMap vs Standard Map
- **Insertion**: `IndexMap` operates at near $O(1)$ time complexity for insertions, with highly predictable memory allocation patterns.
- **Iteration**: Iteration is significantly faster than standard Maps because `IndexMap` iterates over a dense underlying Array, which is extremely cache-friendly in Wasm linearly-addressed memory.

## BitSet Memory Efficiency
`BitSet` compresses boolean values into 32-bit/64-bit integer blocks.
- **Space**: Consumes ~32x less memory than a standard `Array[Bool]`.
- **Set Operations**: Union and Intersection operate at the machine-word level, processing 32 or 64 bits simultaneously, yielding massive performance gains for large-scale graph and ECS (Entity-Component-System) algorithms.
