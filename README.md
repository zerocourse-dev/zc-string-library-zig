# String Library in Zig

A ZeroCourse project for Course 1.3: Systems Programming in C & Zig (Week 2).

## What You'll Build

Implement a string utility library in Zig with these functions:

| Function | Description |
|----------|-------------|
| `my_strlen(str)` | Return length of a null-terminated string |
| `my_concat(dest, str1, str2)` | Safe concatenation with bounds checking into a fixed buffer |
| `my_contains(haystack, needle)` | Check if a substring exists |
| `my_split(allocator, str, delimiter)` | Split string by delimiter (allocator-based) |

## Getting Started

1. Make sure you have Zig installed (0.15.0+):
   ```bash
   zig version
   ```

2. Run the tests (they will all fail initially):
   ```bash
   zig build test
   ```

3. Open `src/string_lib.zig` and implement each function.

4. Run the tests again to check your progress.

## Key Zig Concepts

- **`[]const u8`** — Zig's standard string type (a slice of bytes)
- **`[*:0]const u8`** — Null-terminated string pointer (C-compatible)
- **`Allocator`** — Explicit memory management (no hidden allocations)
- **Error unions (`!T`)** — Functions that can fail return `error!value`
- **`defer`** — Runs cleanup code when the scope exits (like RAII)

## Tips

- Start with `my_strlen` — it only needs a while loop counting until `'\0'`.
- `my_contains` is next — iterate through haystack checking for needle match at each position.
- `my_concat` teaches buffer management — copy bytes into `dest` but stop before the end to leave room for the null terminator.
- `my_split` is hardest — count delimiters first, allocate the result array once, then fill in the slices.
- Use `std.testing.allocator` in your experiments — it automatically detects memory leaks.

## Running Tests

```bash
zig build test                    # Run all tests (human-readable output)
zig build test 2>&1 | head -50   # See first 50 lines of output
```
