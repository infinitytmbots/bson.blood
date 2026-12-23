---
title: Kind
description: "bson.Kind in Blood: every BSON type."
parent: Reference
nav_order: 5
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# Kind

<a id="kind"></a>

```rust
@derive(Copy, Eq, Show)
pub enum Kind {
    Double,
    Str,
    Document,
    Array,
    Binary,
    /// Deprecated by MongoDB, but still found in old data.
    Undefined,
    ObjectId,
    Bool,
    DateTime,
    Null,
    Regex,
    /// Deprecated by MongoDB, but still found in old data.
    DbPointer,
    JavaScript,
    /// Deprecated by MongoDB, but still found in old data.
    Symbol,
    /// Deprecated by MongoDB, but still found in old data.
    CodeWithScope,
    Int32,
    Timestamp,
    Int64,
    Decimal128,
    MinKey,
    MaxKey,
}
```

Every BSON type.

<h2 id="kind-tag">Kind.tag</h2>

```rust
pub fn Kind.tag(kind: Kind) -> u8
```

The byte that marks `kind` on the wire.

<h2 id="kind-from-tag">Kind.from_tag</h2>

```rust
pub fn Kind.from_tag(tag: u8) -> Option<Kind>
```

The kind a wire byte stands for, or `.None` if BSON has no such type.

<h2 id="kind-alias">Kind.alias</h2>

```rust
pub fn Kind.alias(kind: Kind) -> str
```

The name MongoDB's `$type` operator uses, such as `objectId` or `int`.

{% endraw %}
