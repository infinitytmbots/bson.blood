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

- `to_json` uses relaxed Extended JSON. An integer can decode as a different numeric type.
- `to_canonical_json` includes type tags such as `$numberInt` and `$numberLong`. Use it when the numeric type matters.
- `from_json` reads both.
