# Architecture & Design

## IndexMap / IndexSet
The `IndexMap` structure is composed of two synergistic components:
1. `entries: Array[Entry[K, V]]`: A dense array storing the actual key-value pairs in their exact insertion order. This provides cache-friendly contiguous memory.
2. `map: Map[K, Int]`: A sparse map linking a Key to its Index within the dense `entries` array.

When a record is deleted, `IndexMap` typically performs a shift (or swap-remove in future optimizations) and updates the internal `map` pointers, guaranteeing correctness while preserving iteration order.

## BitSet
The `BitSet` employs an `Array[Int]` where each integer acts as a bit-block. 
Indices are decomposed:
- **Block Index**: `index / 32`
- **Bit Offset**: `index % 32`

This standard bit manipulation approach translates seamlessly into highly optimized WebAssembly instructions.
