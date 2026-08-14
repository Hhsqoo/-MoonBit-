# Performance Measurements

性能数据必须由仓库内的可运行基准产生。入口 `src/benchmarks` 使用 `@env.now()`，不依赖外部脚本或不可复现的手工计时。

## Reproduce

```bash
moon run src/benchmarks --target native
```

基准固定使用 `WORKLOAD = 100000`：

- `IndexMap`：写入整数键值后再次查询每个键，输出校验和。
- `BitSet`：设置每三个位置中的一个，再遍历所有置位索引，输出校验和。

## Recorded sample

以下为 Windows 11、MSYS2 UCRT64、MoonBit 0.10.4 的 5 次运行中位数。计时粒度为毫秒，结果会随机器、后台和系统负载变化。

| Workload | Median | Checksum |
| --- | ---: | ---: |
| `IndexMap` 100,000 writes + lookups | 28 ms | `1409965408` |
| `BitSet` 100,000 sets + iteration | 28 ms | `1666683333` |

校验和用于确认循环没有被错误删除或短路；它不是性能指标。跨版本比较时请同时记录 `moon version --all`、目标后端、操作系统和重复次数。

## Complexity notes

- `IndexMap`/`IndexSet` 的哈希访问平均为 `O(1)`；保序删除需要移动数组元素。
- `BitSet` 的单点访问为 `O(1)`，集合运算按底层整数数组长度线性处理。
- `LruCache` 的哈希查找和链表摘接为平均 `O(1)`。
- `PriorityQueue` 的堆顶读取为 `O(1)`，插入和删除堆顶为 `O(log n)`。
- `SortedMap`/`SortedSet` 的 AVL 操作为 `O(log n)`，遍历为 `O(n)`。
- `Graph` 的 BFS、DFS、最短路径、环检测和拓扑排序为 `O(V + E)`；邻接表空间为 `O(V + E)`。
- `DisjointSet` 的 `find`/`union` 为近似 `O(alpha(n))` 摊销复杂度；完整组件枚举为 `O(n)`。
