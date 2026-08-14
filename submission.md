# MoonBit OSC2026 项目材料：moon-collections

## 1. 项目名称

`moon-collections` —— 面向 MoonBit 的高性能扩展数据结构库。

## 2. 项目简介

项目为 MoonBit 生态提供可复用的数据结构与算法包，当前包含 `IndexMap`、`IndexSet`、`BitSet`、`LruCache`、`PriorityQueue`、`SortedMap`、`SortedSet`、`Deque`、`Graph` 和 `DisjointSet`。代码全部使用 MoonBit 原生实现，围绕顺序保持、位压缩、缓存淘汰、优先级调度、有序查询、依赖分析和连通性计算等基础设施场景提供清晰 API。

## 3. 方向与用户

项目属于基础数据结构与算法方向，服务于需要高效集合操作、确定性遍历、缓存淘汰和有序索引的 MoonBit 应用。典型场景包括序列化、AST/编译器数据处理、权限位图、图算法标记、任务调度和内存缓存。

## 4. 交付范围

- `IndexMap`：密集条目数组 + 哈希索引，提供保序删除和快速交换删除。
- `IndexSet`：基于有序数组与哈希索引的去重集合，提供集合运算。
- `BitSet`：基于 `Array[Int]` 的动态位图，支持跨 32 位字边界的读写和集合运算。
- `LruCache`：双向链表与哈希表结合的固定容量缓存。
- `PriorityQueue`：支持自定义比较器的二叉堆。
- `SortedMap`/`SortedSet`：基于 AVL 树的有序映射和有序集合。
- `Deque`：基于可扩容循环缓冲区的双端队列，支持两端均摊 `O(1)` 插入和删除。
- `Graph`：确定性邻接表图，支持 BFS/DFS、最短路径、环检测、拓扑排序、反向图和连通分量。
- `DisjointSet`：基于路径压缩和按秩合并的整数并查集，支持组件大小、成员查询和重置。
- `src/examples`：可复制运行的入门示例。
- `src/benchmarks`：固定工作负载的 native 基准入口和真实输出校验和。

## 5. 原创/参考说明

本项目属于参考成熟数据结构设计并以 MoonBit 原生 API 重新实现的生态移植型项目。实现、测试、文档和 CI 配置均为本仓库的 MoonBit 适配工作。

## 6. 参考来源与许可证

- 参考设计：Rust `indexmap` 的顺序映射/集合思路，以及通用 BitSet、LRU、二叉堆和 AVL 树设计。
- 参考项目：<https://github.com/indexmap-rs/indexmap>
- 参考项目许可证：以其仓库当前 LICENSE 为准；本项目自身使用 Apache-2.0，并未复制其实现代码。

## 7. 公共仓库

- GitHub：<https://github.com/Hhsqoo/moon-collections>
- Gitlink：<https://gitlink.org.cn/Hsoop/moon-collections>

两个镜像由同一位项目创建者维护，Gitlink 不额外虚构贡献者；默认开发分支为 `main`，发布前应确认两端 `main` 指向同一提交。

## 8. 验收复现入口

```bash
moon fmt --check
moon check --fmt --deny-warn
moon check --target all --deny-warn
moon build --target all
moon test --target all --deny-warn
moon info
git diff --exit-code
moon run src/examples
moon run src/benchmarks --target native
```
