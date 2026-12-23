---
title: Package
description: "Reference for bson in Blood: MAX_DEPTH, DecodeOptions, Encode, Decode, wrong_type, ModelAttrs."
parent: Reference
nav_order: 11
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# Package

<h2 id="max-depth">MAX_DEPTH</h2>

```rust
pub const MAX_DEPTH: u64 = 200
```

The deepest nesting this package reads or writes. MongoDB itself stops at 100.

<h2 id="decodeoptions">DecodeOptions</h2>

```rust
@derive(Copy)
pub struct DecodeOptions {
    /// Largest document, in bytes. MongoDB's own limit is 16 MiB.
    pub max_bytes: u64 = 16_777_216,
    /// Deepest nesting, up to MAX_DEPTH. The outer document is level 1.
    pub max_depth: u64 = MAX_DEPTH,
    /// Most values in total. A value takes a few bytes of BSON but far more memory once decoded.
    pub max_values: u64 = 2_000_000,
}
```

Limits for bytes you didn't write yourself.

<h2 id="encode">Encode</h2>

```rust
pub trait Encode {
    fn to_bson(x: Self) -> Value from {};
}
```

<h2 id="decode">Decode</h2>

```rust
pub trait Decode {
    /// Fails with Error.WrongType or Error.OutOfRange. Leave `path` empty: the document
    /// around the value fills it in.
    fn from_bson(v: Value) -> Self from {} fails { Error };
    /// The value to use when a field isn't there. `.None`, the default, makes that an error.
    fn if_missing() -> Option<Self> from {} { .None }
}
```

<h2 id="wrong-type">wrong_type</h2>

```rust
pub fn wrong_type(expected: str, found: Value) -> Error
```

The error for a value of the wrong type, for your own [`Decode`](package.html#decode) implementations.

<h2 id="modelattrs">ModelAttrs</h2>

```rust
pub struct ModelAttrs {
    /// The name to use in BSON, such as `_id`.
    pub rename: str = "",
    /// On an `Option` field: leave it out instead of writing null.
    pub skip_none: bool = false,
}
```

What `@bson.Model(..)` may set on a field or variant.

<h2 id="model">Model</h2>

```rust
@deriver(expand_derives: [bson.Encode, bson.Decode], attrs: bson.ModelAttrs)
pub trait Model {}
```

Derives [`Encode`](package.html#encode) and [`Decode`](package.html#decode).

A struct becomes a document with its fields in order. When reading, unknown fields are ignored,
and a missing one falls back to `.None` for an `Option` or to the field's default if it has
one. An enum without payloads becomes its variant's name.

```rust
@derive(bson.Model)
struct User {
    @bson.Model(rename: "_id")
    id: bson.ObjectId,
    name: str,
    visits: i64 = 0,
}
```

<h2 id="to-document">to_document</h2>

```rust
pub fn to_document<T: Encode>(x: T) -> Document from {} fails { Error }
```

Your value as a document. Fails if `T` isn't written as one.

<h2 id="from-document">from_document</h2>

```rust
pub fn from_document<T: Decode>(d: Document) -> T from {} fails { Error }
```

A `T` from a document.

<h2 id="derive-encode">derive_encode</h2>

```rust
pub fn derive_encode(s: std.meta.Schema) -> std.meta.DerivePlan
```

Compile-time half of `@derive(bson.Model)` for [`Encode`](package.html#encode).

<h2 id="derive-decode">derive_decode</h2>

```rust
pub fn derive_decode(s: std.meta.Schema) -> std.meta.DerivePlan
```

Compile-time half of `@derive(bson.Model)` for [`Decode`](package.html#decode).

{% endraw %}
