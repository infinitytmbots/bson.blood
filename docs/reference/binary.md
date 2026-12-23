---
title: Binary
description: "bson.Binary in Blood: bytes, tagged with what they mean."
parent: Reference
nav_order: 1
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# Binary

<a id="binary"></a>

```rust
@derive(Eq, Hash)
pub struct Binary {
    /// One of the constants below, or 128 to 255 for your own use.
    pub subtype: u8,
    pub bytes: Vec<u8>,
}
```

Bytes, tagged with what they mean.

<h2 id="binary-generic">Binary.GENERIC</h2>

```rust
pub const Binary.GENERIC: u8 = 0
```

<h2 id="binary-function">Binary.FUNCTION</h2>

```rust
pub const Binary.FUNCTION: u8 = 1
```

<h2 id="binary-old">Binary.OLD</h2>

```rust
pub const Binary.OLD: u8 = 2
```

The old generic subtype. Its extra length prefix is added and removed for you.

<h2 id="binary-uuid-old">Binary.UUID_OLD</h2>

```rust
pub const Binary.UUID_OLD: u8 = 3
```

UUIDs from old drivers, whose byte order depended on the language.

<h2 id="binary-uuid">Binary.UUID</h2>

```rust
pub const Binary.UUID: u8 = 4
```

<h2 id="binary-md5">Binary.MD5</h2>

```rust
pub const Binary.MD5: u8 = 5
```

<h2 id="binary-encrypted">Binary.ENCRYPTED</h2>

```rust
pub const Binary.ENCRYPTED: u8 = 6
```

<h2 id="binary-column">Binary.COLUMN</h2>

```rust
pub const Binary.COLUMN: u8 = 7
```

<h2 id="binary-sensitive">Binary.SENSITIVE</h2>

```rust
pub const Binary.SENSITIVE: u8 = 8
```

<h2 id="binary-vector">Binary.VECTOR</h2>

```rust
pub const Binary.VECTOR: u8 = 9
```

Packed numbers, used by vector search.

<h2 id="binary-user-defined">Binary.USER_DEFINED</h2>

```rust
pub const Binary.USER_DEFINED: u8 = 128
```

The first subtype free for your own use.

<h2 id="binary-new">Binary.new</h2>

```rust
pub fn Binary.new(move bytes: Vec<u8>) -> Binary
```

Plain bytes, with the generic subtype.

<h2 id="binary-from-uuid">Binary.from_uuid</h2>

```rust
pub fn Binary.from_uuid(id: std.Uuid) -> Binary
```

A UUID in subtype 4.

<h2 id="binary-to-uuid">Binary.to_uuid</h2>

```rust
pub fn Binary.to_uuid(b: Binary) -> Option<std.Uuid>
```

The UUID, if this is subtype 4 and 16 bytes long.

{% endraw %}
