<div align="center">
  <h1>🌕 Moon Collections</h1>
  <p><strong>面向 MoonBit 的高性能扩展数据结构核心库</strong></p>
  
  [![MoonBit](https://img.shields.io/badge/Language-MoonBit-purple.svg)](https://moonbitlang.com)
  [![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
</div>

## ✨ 简介

`moon-collections` 致力于为 MoonBit 生态提供高性能、稳定且经过充分测试的扩展数据结构。由于底层的严密优化，本项目特别适合 WebAssembly 以及前端高性能场景。它目前填补了 MoonBit 标准库中在特定高性能场景下的空白。

## 📦 包含模块

### 1. `IndexMap` (保持插入顺序的哈希表)
内部巧妙融合了密集数组与稀疏映射，不仅能实现 $O(1)$ 的高速查询，还能**严格按照插入顺序进行遍历**。
- 非常适合序列化/反序列化（如 JSON）。
- 带有顺序依赖的缓存淘汰。

### 2. `IndexSet` (有序集合)
基于 `IndexMap` 衍生的高性能有序集合，自动去重且保留元素的插入次序。

### 3. `BitSet` (高效位图)
基于原生的 `Array[Int]` 构建，完美封装了位操作。
- 支持 `set`, `get`, `clear`, `flip` 等原子操作。
- 原生支持集合级别的 `union` (并集) 和 `intersection` (交集)。
- 能够节省大量内存（是常规 Bool 数组的约 32 倍空间利用率）。

## 🚀 快速入门

### IndexMap / IndexSet 示例

```moonbit
let map : IndexMap[String, Int] = IndexMap::new()
map.set("moon", 1)
map.set("bit", 2)

// 保证按照插入的顺序输出：moon, bit
map.each(fn(k, v) {
  println(k)
})

let set : IndexSet[String] = IndexSet::new()
set.insert("hello")
set.insert("world")
```

### BitSet 示例

```moonbit
let bs1 = BitSet::new()
bs1.set(10)
bs1.set(20)

let bs2 = BitSet::new()
bs2.set(20)
bs2.set(30)

// 集合操作
bs1.union(bs2)
assert_eq(bs1.get(30), true) // true
```

## 🛡️ 贡献与许可
该项目遵循 Apache 2.0 许可证。本项目是为了参赛构思构建，也欢迎社区提交 Issue 和 PR 共同完善 MoonBit 的基础设施！
