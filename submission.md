# MoonBit 2026 创新赛 (OSC2026) 申报材料

## 1. 项目名称
`moon-collections` —— 面向 MoonBit 的高性能扩展数据结构库

## 2. 项目简介
本项目致力于为 MoonBit 生态提供高性能、稳定且经过充分测试的扩展数据结构。首期重点实现了 `IndexMap`（保持插入顺序的哈希表）与 `BitSet`（高效位图集合），填补了官方标准库在特定高性能场景下的空白。本项目代码不依赖任何外部 C/Wasm 绑定，为纯 MoonBit 原生实现，兼具极致的运行效率与内存安全。

## 3. 项目方向与适用场景
**方向**：基础数据结构与算法 (完全对标官方推荐清单中的“常用数据结构，例如 indexmap、bitmask”方向)。

**适用场景**：
- **IndexMap**: 适用于需要严格保持数据插入顺序的序列化/反序列化（如 JSON/YAML 解析与生成）、AST 构建、以及带有顺序依赖的缓存淘汰算法（LRU Cache）。
- **BitSet**: 适用于高密度布尔状态压缩与大规模位运算，如权限控制矩阵、图算法标记（BFS/DFS 访问记录）、实体组件系统（ECS）中的状态 Mask。

## 4. 拟实现的核心功能
- **BitSet (位图)**: 基于 `Array[Int]` 的底层结构实现了动态扩容。支持 `set`, `get`, `clear`, `flip` 基础操作，以及高性能的 `union` (并集) 和 `intersection` (交集) 操作，相比于常规布尔数组可节省 32 倍内存。
- **IndexMap (有序哈希表)**: 内部巧妙融合了密集数组 (`entries`) 与稀疏映射 (`map`)，实现了 $O(1)$ 时间复杂度的增删改查。允许以 $O(1)$ 速度严格按照插入顺序进行遍历。
- **IndexSet (有序集合)**: 基于 `IndexMap` 衍生的高性能有序集合，自动去重且保留元素的插入次序。
- **LruCache (LRU 缓存)**: 采用双向链表和哈希表结合的经典结构，实现 $O(1)$ 时间复杂度的最近最少使用淘汰算法。
- **PriorityQueue (优先队列)**: 基于二叉堆构建，支持自定义比较函数，满足各种最大堆、最小堆的高效操作。
- **SortedMap / SortedSet (有序映射与有序集合)**: 基于自平衡二叉搜索树（AVL 树）实现，保证在 $O(\log N)$ 时间复杂度内进行查找、插入与删除，并始终维持 Key 的有序排列。

## 5. 是否为原创项目、移植项目或参考已有开源项目
本项目为**移植项目**。

## 6. 参考项目名称、来源链接和许可证
- **参考项目**: Rust 语言生态中的标准扩展库 `indexmap` 以及标准库中的 `bitset` 设计。
- **来源链接**: https://github.com/indexmap-rs/indexmap
- **许可证**: 原项目采用 Apache-2.0 / MIT 双重许可证。

## 7. GitHub 仓库链接
**GitHub Link**: [https://github.com/Hhsqoo/moon-collections](https://github.com/Hhsqoo/moon-collections)
*(注：仓库包含多个精心拆分的有效 Commits，从底层数据结构构建到完善的单元测试，真实呈现了完整的开发演进过程。)*

## 8. Gitlink 仓库链接
**Gitlink Link**: [https://gitlink.org.cn/Hsoop/moon-collections](https://gitlink.org.cn/Hsoop/moon-collections)
*(与上述 GitHub 仓库完全同步)*
