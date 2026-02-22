// string_lib.zig — String Library in Zig
//
// Implement the functions below. Each function has a description and examples.
// Run `zig build test` to check your solutions.
//
// Hint: Start with my_strlen (simplest), then my_contains, then my_concat,
// then my_split. my_split is the most complex because it requires dynamic
// memory allocation.

const std = @import("std");
const Allocator = std.mem.Allocator;

/// Return the length of a null-terminated string, not counting the
/// null terminator. Walk the pointer forward until you hit '\0'.
///
/// Examples:
///   my_strlen("hello") => 5
///   my_strlen("")      => 0
///
pub fn my_strlen(str: [*:0]const u8) usize {
    // TODO: Implement this function.
    // Walk the pointer forward, counting characters, until you
    // encounter the sentinel value '\0'.
    _ = str;
    return 0;
}

/// Safely concatenate two slices into a fixed-size destination buffer.
/// Returns the number of bytes written (not counting the null terminator).
/// The result is always null-terminated. If the combined length exceeds
/// the buffer capacity (dest.len - 1), truncate to fit.
///
/// Examples:
///   var buf: [20]u8 = undefined;
///   const n = my_concat(&buf, "hello", " world");
///   // buf[0..n] == "hello world", n == 11
///
///   var small: [6]u8 = undefined;
///   const m = my_concat(&small, "hello", " world");
///   // buf[0..m] == "hello", m == 5  (truncated to fit)
///
pub fn my_concat(dest: []u8, str1: []const u8, str2: []const u8) usize {
    // TODO: Implement this function.
    // 1. Copy bytes from str1 into dest, up to the available space (dest.len - 1)
    // 2. Copy bytes from str2 into the remaining space
    // 3. Null-terminate: dest[written] = 0
    // 4. Return the number of bytes written (not counting the null)
    _ = dest;
    _ = str1;
    _ = str2;
    return 0;
}

/// Check if haystack contains the substring needle.
/// An empty needle is always found (returns true).
///
/// Examples:
///   my_contains("hello world", "world") => true
///   my_contains("hello world", "xyz")   => false
///   my_contains("anything", "")         => true
///
pub fn my_contains(haystack: []const u8, needle: []const u8) bool {
    // TODO: Implement this function.
    // For each position i in haystack where there are enough remaining
    // characters, check if haystack[i..i+needle.len] equals needle.
    _ = haystack;
    _ = needle;
    return false;
}

/// Split a string by a single-byte delimiter. Returns an allocated
/// slice of slices, where each inner slice points into the original
/// string (no copies). The caller owns the returned outer slice and
/// must free it with allocator.free().
///
/// Examples:
///   const parts = try my_split(allocator, "a,b,c", ',');
///   defer allocator.free(parts);
///   // parts.len == 3, parts[0] == "a", parts[1] == "b", parts[2] == "c"
///
///   const parts2 = try my_split(allocator, "hello", ',');
///   defer allocator.free(parts2);
///   // parts2.len == 1, parts2[0] == "hello"
///
pub fn my_split(allocator: Allocator, str: []const u8, delimiter: u8) ![]const []const u8 {
    // TODO: Implement this function.
    // 1. Count the number of delimiters to determine how many parts there will be
    // 2. Allocate a slice of (count + 1) []const u8 slices
    // 3. Walk through str, recording the start of each part and its length
    // 4. Return the allocated slice
    _ = str;
    _ = delimiter;
    const result = try allocator.alloc([]const u8, 1);
    result[0] = "";
    return result;
}
