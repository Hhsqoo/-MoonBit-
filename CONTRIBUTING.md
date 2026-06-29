# Contributing to Moon-Collections

Thank you for your interest in contributing to **moon-collections**! 
We welcome all contributions, from bug reports to new features and documentation improvements.

## Development Workflow

1. Fork the repository
2. Install the [MoonBit toolchain](https://moonbitlang.com)
3. Write your code and add corresponding tests in `*_test.mbt`
4. Run formatting and tests:
   ```bash
   moon fmt
   moon test
   ```
5. Submit a Pull Request.

## Code Style
Please adhere to the standard MoonBit style. We encourage the use of `moon fmt` to automatically format all files before committing.

## Submitting a PR
When submitting a PR, make sure your PR title follows the conventional commits format, e.g.:
- `feat(indexmap): add pop method`
- `fix(bitset): resolve out-of-bounds issue`
- `docs: update performance benchmarks`
