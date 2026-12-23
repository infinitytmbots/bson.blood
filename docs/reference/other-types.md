---
title: Other types
description: "Reference for bson in Blood: Error.offset, Error.path, Error."
parent: Reference
nav_order: 10
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# Other types

<h2 id="error-offset">Error.offset</h2>

```rust
pub fn Error.offset(e: Error) -> Option<u64>
```

Where in the input the failure happened, when that is known.

<h2 id="error-path">Error.path</h2>

```rust
pub fn Error.path(e: Error) -> str
```

The dotted path of the field at fault, such as `address.zip`, or `""` when there is none.

<h2 id="error">Error</h2>

```rust
@derive(Eq)
pub enum Error {
    /// The bytes aren't valid BSON.
    Malformed { at: u64, reason: str },
    /// Text in the BSON isn't valid UTF-8.
    InvalidUtf8 { at: u64 },
    /// BSON has no type with this byte.
    UnknownType { at: u64, tag: u8 },
    /// Documents are nested deeper than the limit.
    TooDeep { limit: u64 },
    /// The input or output is bigger than the limit, in bytes (or in values, for `max_values`).
    TooLarge { size: u64, limit: u64 },
    /// The text isn't valid Extended JSON.
    Json { at: u64, reason: str },
    /// The text isn't a valid `what`, such as an ObjectId.
    Invalid { what: str, at: u64 },
    /// `what` holds a NUL byte, which BSON uses to end keys and regular expressions.
    NulByte { what: str },
    /// The document has no field at `path`.
    Missing { path: str },
    /// The field at `path` holds another type.
    WrongType { path: str, expected: str, found: Kind },
    /// The number at `path` doesn't fit in `expected`.
    OutOfRange { path: str, expected: str },
}
```

Every failure in this package. Offsets count bytes from the start of the input.

{% endraw %}
