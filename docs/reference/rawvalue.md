---
title: RawValue
description: "bson.RawValue in Blood: a value still in its bytes, with its framing already checked."
parent: Reference
nav_order: 8
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# RawValue

<a id="rawvalue"></a>

```rust
@derive(Copy)
pub struct RawValue {
    // private fields
}
```

A value still in its bytes, with its framing already checked.

<h2 id="rawvalue-kind">RawValue.kind</h2>

```rust
pub fn RawValue.kind(v: RawValue) -> Kind
```

<h2 id="rawvalue-bytes">RawValue.bytes</h2>

```rust
pub fn RawValue.bytes(v: RawValue) -> [u8]
```

The value's bytes, exactly as stored.

<h2 id="rawvalue-as-bool">RawValue.as_bool</h2>

```rust
pub fn RawValue.as_bool(v: RawValue) -> Option<bool>
```

<h2 id="rawvalue-as-i64">RawValue.as_i64</h2>

```rust
pub fn RawValue.as_i64(v: RawValue) -> Option<i64>
```

An `Int32` or `Int64`.

<h2 id="rawvalue-as-f64">RawValue.as_f64</h2>

```rust
pub fn RawValue.as_f64(v: RawValue) -> Option<f64>
```

A `Double`, or an `Int32`.

<h2 id="rawvalue-as-str-bytes">RawValue.as_str_bytes</h2>

```rust
pub fn RawValue.as_str_bytes(v: RawValue) -> Option<[u8]>
```

The text of a `Str`, as valid UTF-8 bytes in place.

<h2 id="rawvalue-as-binary">RawValue.as_binary</h2>

```rust
pub fn RawValue.as_binary(v: RawValue) -> Option<(u8, [u8])>
```

The binary subtype and borrowed payload, without either length prefix for old binary data.

<h2 id="rawvalue-as-object-id">RawValue.as_object_id</h2>

```rust
pub fn RawValue.as_object_id(v: RawValue) -> Option<ObjectId>
```

<h2 id="rawvalue-as-date-time">RawValue.as_date_time</h2>

```rust
pub fn RawValue.as_date_time(v: RawValue) -> Option<DateTime>
```

<h2 id="rawvalue-as-document">RawValue.as_document</h2>

```rust
pub fn RawValue.as_document(v: RawValue) -> Option<RawDocument> fails { Error }
```

A nested document or array, in place. An array's keys are `0`, `1` and so on.

<h2 id="rawvalue-to-value">RawValue.to_value</h2>

```rust
pub fn RawValue.to_value(v: RawValue) -> Value fails { Error }
```

Copies the value out, with the default limits on depth and number of values.

<h2 id="rawentry">RawEntry</h2>

```rust
@derive(Copy)
pub struct RawEntry {
    /// The key, as valid UTF-8.
    pub key: [u8],
    pub value: RawValue,
}
```

One field of a [`RawDocument`](rawdocument.html#rawdocument).

<h2 id="rawiter-next">RawIter.next</h2>

```rust
pub fn RawIter.next(mut it: RawIter) -> Option<RawEntry> fails { Error }
```

The next field, or `.None` at the end.

<h2 id="rawiter">RawIter</h2>

```rust
@derive(Copy)
pub struct RawIter {
    // private fields
}
```

Walks the fields of a [`RawDocument`](rawdocument.html#rawdocument).

{% endraw %}
