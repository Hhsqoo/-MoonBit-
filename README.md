<div align="center">
  <h1>🌕 Moon Collections</h1>
  <p><strong>面向 MoonBit 的高性能扩展数据结构核心库</strong></p>
  
  [![MoonBit](https://img.shields.io/badge/Language-MoonBit-purple.svg)](https://moonbitlang.com)
  [![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
</div>

## ✨ 简介

`moon-collections` 致力于为 MoonBit 生态提供高性能、稳定且经过充分测试的扩展数据结构。由于底层的严密优化，本项目特别适合 WebAssembly 以及前端/系统级高性能场景。它完美填补了 MoonBit 标准库中在特定高性能场景下的空白。

本项目完全兼容 **MoonBit v0.10.0+ (2026年最新标准)**，实现了零警告（zero warnings），且支持完备的测试、格式规范以及丰富的文档级 `mbt check` 用例。

## 📦 包含模块

### 1. `IndexMap[K, V]` (保持插入顺序的哈希表)
内部巧妙融合了密集数组与稀疏映射，不仅能实现 $O(1)$ 的高速查询，还能**严格按照插入顺序进行遍历**。
- 非常适合序列化/反序列化（如 JSON）。
- 支持符合 Rust 生态 `indexmap` 规范的删除方式：
  - `shift_remove`：平移式删除，保持原有插入顺序，时间复杂度 $O(N)$。
  - `swap_remove`：交换式删除，与末尾元素交换，不保持顺序但速度极快，时间复杂度 $O(1)$。
- 提供了键/值/元素迭代器：`keys()`、`values()`、`iter()` 和 `iter2()`。
- 实现极简接口：`is_empty()`、`clear()`、`from_iter()`、`get_or_init()`，以及 `Eq`、`Debug` 和 `ToJson` 协议。

### 2. `IndexSet[T]` (有序集合)
基于 `IndexMap` 衍生的高性能有序集合，自动去重且保留元素的插入次序。
- 提供了 `shift_remove` 与 `swap_remove` 两种删除策略。
- 原生支持集合代数运算：`union`（并集）、`intersection`（交集）、`difference`（差集）与 `symmetric_difference`（对称差集）。
- 支持迭代器 `iter()`，并实现了 `Eq`、`Debug` 和 `ToJson` 协议。

### 3. `BitSet` (高效位图)
基于原生的 `Array[Int]` 构建，完美封装了位操作。
- 支持 `set`, `get`, `clear`, `flip` 等原子操作，以及别名方法 `contains`。
- 使用机器级指令 `Int::popcnt` 实现的 `count()` 方法，用于极速计算被置为 true 的 bit 总数。
- 原生支持集合级别的 `union` (并集)、`intersection` (交集)、`difference` (差集) 和 `symmetric_difference` (对称差集)。
- 实现了 `iter()` 迭代器，仅遍历所有值为 true 的索引，极大提高稀疏矩阵下的检索效率。
- 实现 `Eq`、`Debug`、`Show` 和 `ToJson` 协议，节省大量内存（是常规 Bool 数组的约 32 倍空间利用率）。

## 🚀 快速入门

### IndexMap / IndexSet 示例

```moonbit
let map : IndexMap[String, Int] = IndexMap::new()
map.set("moon", 1)
map.set("bit", 2)
map.set("lang", 3)

// 保证按照插入的顺序输出：moon, bit, lang
map.each(fn(k, v) {
  println(k)
})

// 键迭代器
let keys = map.keys().to_array() // ["moon", "bit", "lang"]

// 快速交换删除 O(1)
map.swap_remove("moon") 
let keys_after = map.keys().to_array() // ["lang", "bit"]
```

### BitSet 示例

```moonbit
let bs1 = BitSet::new()
bs1.set(10)
bs1.set(20)

let bs2 = BitSet::new()
bs2.set(20)
bs2.set(30)

// 集合并集
bs1.union(bs2)
assert_eq(bs1.contains(30), true) // true

// 计算置位总数
println(bs1.count().to_string()) // 3

// 迭代器输出置位索引
let indices = bs1.iter().to_array() // [10, 20, 30]
```

## 🛡️ 贡献与许可
该项目遵循 Apache 2.0 许可证。本项目是为了参赛构思构建，也欢迎社区提交 Issue 和 PR 共同完善 MoonBit 的基础设施！

