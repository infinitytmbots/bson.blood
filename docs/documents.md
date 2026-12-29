---
title: Documents
description: "Build BSON documents in Blood, look up fields by type, read without copying, and see how Blood and BSON types match."
nav_order: 2
---

# Documents

Build a document with `bson.doc()` and `with`. Documents keep their field order. If a key appears twice, both entries survive and `get` returns the first.

```rust
test "docs: build and look up" {
    let order = bson.doc().with("total", 40i32).with("tags", bson.array(["new", "gift"])).with("ship", bson.doc().with("zip", 75001i32))
    assert order.get<i64>("total")? == 40
    assert order.get<Vec<str>>("tags")? == ["new", "gift"]
    assert order.get<bson.Document>("ship")?.get<i32>("zip")? == 75001
    assert order.get<Option<str>>("note")? == .None
}
```

- `get` converts numbers only when nothing is lost, so an `i32` can be read as an `i64`. Other mismatches are errors that name the field.
- Ask for an `Option` when a field may be missing.
- `insert` changes a document in place, `remove` takes a field out, and `entries` walks over them.
- Write operators such as `r"$set"` as raw strings. In an ordinary Blood string, `$name` inserts a variable.
- A `Vec<u8>` becomes an array of numbers. Use `bson.Binary` for bytes.

## Read without copying

Use `RawDocument.new(bytes)` for exactly one document. When a buffer holds several documents, `parse_prefix` borrows the first one. Its byte length includes the length prefix and final NUL.

```rust
test "docs: read in place" {
    let out = std.bytes.Bytes.new()
    bson.doc().with("tags", bson.array(["new", "gift"])).write_to(mut out)?
    bson.doc().with("total", 40i32).write_to(mut out)?

    let first = bson.RawDocument.parse_prefix(out)?
    assert first.count()? == 1
    assert first.get_path("tags.1")? is .Some(tag) && std.bytes.eq(tag.as_str_bytes() ?? [], "gift")
    let second = bson.RawDocument.new(out.view_range(first.bytes().len(), out.len()))?
    assert second.get("total")? is .Some(n) && n.as_i64() == .Some(40)
}
```

- `get("a.b")` looks up one literal key. `get_path("a.b")` looks up `b` inside `a`. Each step takes the first match. Array indexes start at zero. Missing fields and paths through a scalar return `.None`.
- `count()` walks the current level once, including duplicate keys. For an array, call `as_document()?` on the raw value and count the entries in the resulting view.
- `as_binary()` returns the subtype and a borrowed slice of the payload. It strips the extra length prefix on old binary data.

Lookups check the fields they pass. Nested documents and arrays get a length and terminator check until you descend into them. Call `validate()` to check every field at every level.

## Types

| Blood | BSON |
|---|---|
| `i8`, `i16`, `i32`, `u8`, `u16` | 32-bit integer |
| `i64`, `u32`, `u64` | 64-bit integer, or Decimal128 for a `u64` that doesn't fit |
| `f32`, `f64` | double |
| `str`, `bool` | string, bool |
| `Vec<T>`, `Option<T>` | array, `T` or null |
| `bson.DateTime`, `std.time.Timestamp` | datetime, to the millisecond |
| `bson.ObjectId`, `bson.Decimal128`, `bson.Binary`, `bson.Regex`, `bson.Timestamp` | the type of the same name |
| `std.Uuid` | binary, subtype 4 |
| `bson.Document`, `bson.Value` | a document, any value |
