# Changelog

## [0.3.0] - 2026-08-08

### Added

- Added a native benchmark entry point under `src/benchmarks`.
- Added boundary coverage for all eight data-structure packages.
- Added a growable circular-buffer `Deque` package for double-ended workloads.
- Added reproducible installation, validation, architecture, and performance documentation.
- Added cross-platform GitHub Actions validation for MoonBit 0.10.3, all targets, and generated interfaces.

### Fixed

- Made negative `BitSet` indexes safe no-ops instead of allowing invalid array access.
- Made non-positive `BitSet` capacities produce an empty bitset.
- Updated the example package manifest to current `pkgtype(kind: "executable")` syntax.

## [0.2.0] - 2026-07-13

- Expanded the collection set with `LruCache`, `PriorityQueue`, `SortedMap`, and `SortedSet`.
- Added multi-platform CI and package publication metadata.
