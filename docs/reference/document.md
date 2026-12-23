---
title: Document
description: "bson.Document in Blood: an ordered list of fields."
parent: Reference
nav_order: 4
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# Document

<a id="document"></a>

```rust
@derive(Eq)
pub struct Document {
    // private fields
}
```

An ordered list of fields.

Lookups scan from the front, which is fastest for the small documents MongoDB is used with.
BSON allows a key twice; decoding keeps both, and lookups find the first.

<h2 id="document-from-bytes">Document.from_bytes</h2>

```rust
pub fn Document.from_bytes(bytes: [u8]) -> Document fails { Error }
```

Reads one document, which must fill `bytes` exactly.

<h2 id="document-from-bytes-with">Document.from_bytes_with</h2>

```rust
pub fn Document.from_bytes_with(bytes: [u8], options: DecodeOptions) -> Document fails { Error }
```

Like [`Document.from_bytes`](document.html#document-from-bytes), with your own limits.

<h2 id="document-to-bytes">Document.to_bytes</h2>

```rust
pub fn Document.to_bytes(d: Document) -> Vec<u8> fails { Error }
```

The document as BSON.

Fails if a key or regex holds a NUL byte, if nesting passes [`MAX_DEPTH`](package.html#max-depth), or if the result
would pass 2 GiB.

<h2 id="document-write-to">Document.write_to</h2>

```rust
pub fn Document.write_to(d: Document, mut out: std.bytes.Bytes) fails { Error }
```

Appends the document to `out`, which is left as it was on failure.

<h2 id="document-new">Document.new</h2>

```rust
pub fn Document.new() -> Document
```

<h2 id="document-len">Document.len</h2>

```rust
pub fn Document.len(d: Document) -> u64
```

<h2 id="document-is-empty">Document.is_empty</h2>

```rust
pub fn Document.is_empty(d: Document) -> bool
```

<h2 id="document-entries">Document.entries</h2>

```rust
pub fn Document.entries(d: Document) -> [Entry]
```

The fields in order.

<h2 id="document-into-entries">Document.into_entries</h2>

```rust
pub fn Document.into_entries(move d: Document) -> Vec<Entry>
```

The fields in order, taking the document apart.

<h2 id="document-with">Document.with</h2>

```rust
pub fn Document.with<T: Encode>(move d: Document, key: view str, value: T) -> Document from {}
```

Sets `key` and returns the document, so calls can be chained.

<h2 id="document-with-value">Document.with_value</h2>

```rust
pub fn Document.with_value(move d: Document, key: view str, move value: Value) -> Document
```

Like [`Document.with`](document.html#document-with), for a [`Value`](value.html#value) you can hand over.

<h2 id="document-insert">Document.insert</h2>

```rust
pub fn Document.insert<T: Encode>(mut d: Document, key: view str, value: T)
```

Sets `key`, replacing its value in place or adding it at the end.

<h2 id="document-insert-value">Document.insert_value</h2>

```rust
pub fn Document.insert_value(mut d: Document, key: view str, move value: Value)
```

Like [`Document.insert`](document.html#document-insert), for a [`Value`](value.html#value) you can hand over.

<h2 id="document-push">Document.push</h2>

```rust
pub fn Document.push<T: Encode>(mut d: Document, key: view str, value: T)
```

Adds a field at the end without looking for `key` first. Faster for wide documents, and the
way to write a key twice.

<h2 id="document-push-value">Document.push_value</h2>

```rust
pub fn Document.push_value(mut d: Document, key: view str, move value: Value)
```

Like [`Document.push`](document.html#document-push), for a [`Value`](value.html#value) you can hand over.

<h2 id="document-contains">Document.contains</h2>

```rust
pub fn Document.contains(d: Document, key: str) -> bool
```

<h2 id="document-get">Document.get</h2>

```rust
pub fn Document.get<T: Decode>(d: Document, key: str) -> T from {} fails { Error }
```

Reads `key` as a `T`, converting numbers when nothing is lost.

Fails with `Error.Missing`, `Error.WrongType` or `Error.OutOfRange`, each naming the
field. Ask for an `Option<T>` when the field may be missing or null.

<h2 id="document-get-view">Document.get_view</h2>

```rust
pub fn Document.get_view(d: Document, key: str) -> Option<view Value>
```

Borrows the value of `key`.

<h2 id="document-remove">Document.remove</h2>

```rust
pub fn Document.remove(mut d: Document, key: str) -> Option<Value>
```

Removes `key` and returns its value. The other fields keep their order.

<h2 id="document-to-json">Document.to_json</h2>

```rust
pub fn Document.to_json(d: Document) -> str
```

Relaxed Extended JSON: easy to read, but numbers lose their exact BSON type.

It fails for nothing, but nesting past 128 levels can't be read back.

<h2 id="document-to-canonical-json">Document.to_canonical_json</h2>

```rust
pub fn Document.to_canonical_json(d: Document) -> str
```

Canonical Extended JSON: every value keeps its exact BSON type.

<h2 id="document-from-json">Document.from_json</h2>

```rust
pub fn Document.from_json(text: str) -> Document fails { Error }
```

Reads a JSON object, taking canonical, relaxed and mixed Extended JSON.

Plain integers become an `Int32` or `Int64`, whichever is the smallest that fits, and other
numbers a `Double`. Type wrappers must be complete and exact. Nesting stops at 128 levels.

<h2 id="document-from-json-with">Document.from_json_with</h2>

```rust
pub fn Document.from_json_with(text: str, options: DecodeOptions) -> Document fails { Error }
```

Applies the input byte limit before parsing. Each field and array element, including
those inside Extended JSON wrappers, counts towards the value budget.

<h2 id="entry">Entry</h2>

```rust
@derive(Eq)
pub struct Entry {
    pub key: str,
    pub value: Value,
}
```

One field of a [`Document`](document.html#document).

<h2 id="doc">doc</h2>

```rust
pub fn doc() -> Document
```

An empty document, ready for [`Document.with`](document.html#document-with).

<h2 id="value">value</h2>

```rust
pub fn value<T: Encode>(x: T) -> Value from {}
```

Anything that can be written as BSON, as a [`Value`](value.html#value): `bson.value(5i32)`.

<h2 id="array">array</h2>

```rust
pub fn array<T: Encode>(items: [T]) -> Value from {}
```

An array from a list of anything that can be written as BSON: `bson.array(["a", "b"])`. For mixed
types, pass a list of [`Value`](value.html#value)s.

{% endraw %}
