---
title: Untrusted input
description: "Set byte, depth and field limits for BSON and Extended JSON in Blood."
nav_order: 5
---

# Untrusted input

The BSON decoder checks lengths, nesting, UTF-8 and type bytes. For small requests you can reject oversized documents before decoding their fields. This example accepts up to 64 KiB of JSON.

```rust
fn read_event(body: str) -> bson.Document fails { bson.Error } {
    bson.Document.from_json_with(body, bson.DecodeOptions { max_bytes: 65_536, max_depth: 16, max_values: 5_000 })?
}

test "docs: limits" {
    assert read_event(r#"{"ok": true}"#)?.get<bool>("ok")?
    assert (try read_event("[".repeat(100))) is .Err(_)
    assert (try read_event("{\"a\":\"${"x".repeat(70_000)}\"}")) is .Err(.TooLarge { .. })
}
```

`Document.from_bytes_with` takes the same options for BSON.

| Limit | Default |
|---|---|
| `max_bytes` | 16 MiB of input, including JSON whitespace |
| `max_depth` | 200 for BSON, capped at 128 for Extended JSON by Blood 0.0.23 |
| `max_values` | 2,000,000 fields and array elements, including Extended JSON wrapper fields |

The outer document counts as level 1. Extended JSON wrappers can add both bytes and levels to the same data.

{: .warning }
> A valid BSON document can contain query operators such as `$ne`. Read the fields you expect as typed values and build the filter yourself.
