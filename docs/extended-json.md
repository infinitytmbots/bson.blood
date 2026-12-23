---
title: Extended JSON
description: "Convert between BSON and MongoDB Extended JSON in Blood, in the relaxed or the canonical form."
nav_order: 4
---

# Extended JSON

Extended JSON is MongoDB's way to write BSON as text.

```rust
test "docs: Extended JSON" {
    let d = bson.Document.from_json(r#"{"n": 5, "at": {"$date": "2026-12-23T00:00:00Z"}}"#)?
    assert d.to_json() == r#"{"n":5,"at":{"$date":"2026-12-23T00:00:00Z"}}"#
    assert d.to_canonical_json() == r#"{"n":{"$numberInt":"5"},"at":{"$date":{"$numberLong":"1797984000000"}}}"#
}
```

- `to_json` is easy to read, but a number can come back as another type.
- `to_canonical_json` keeps every type exactly. Use it for backups and tests.
- `from_json` reads both.
