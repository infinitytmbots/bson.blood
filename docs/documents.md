---
title: Documents
description: "Build BSON documents in Blood, look up fields by type, read without copying, and see how Blood and BSON types match."
nav_order: 2
---

# Documents

Build a document with `bson.doc()` and `with`. Fields keep their order.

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

A `RawDocument` stays in its bytes and allocates nothing. It suits large documents of which you need a few fields.

```rust
test "docs: read in place" {
    let bytes = bson.doc().with("skip", "a long text").with("count", 3i32).to_bytes()?
    let count = bson.RawDocument.new(bytes)?.get("count")?
    assert count is .Some(n) && n.as_i64() == .Some(3)
}
```

It checks what it passes on the way. Call `validate()` first if the rest must be sound too.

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
