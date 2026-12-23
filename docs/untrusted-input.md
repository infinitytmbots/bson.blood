---
title: Untrusted input
description: "Decode BSON and Extended JSON from strangers safely in Blood, with limits on size, depth and number of values."
nav_order: 5
---

# Untrusted input

Lengths, nesting, UTF-8 and type bytes are checked before they are trusted. Bad input is an error with its position, never a crash.

Set tighter limits when you know what to expect:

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
| `max_bytes` | 16 MiB of input |
| `max_depth` | 200 for BSON, 128 for Extended JSON |
| `max_values` | 2,000,000 fields and array elements |

{: .warning }
> Valid isn't the same as safe. A document from a user can contain MongoDB operators such as `$ne`. Never use one as a filter. Read the fields you expect, and build the filter from them.
