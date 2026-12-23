---
title: RawDocument
description: "bson.RawDocument in Blood: a document still in its bytes."
parent: Reference
nav_order: 7
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# RawDocument

<a id="rawdocument"></a>

```rust
@derive(Copy)
pub struct RawDocument {
    // private fields
}
```

A document still in its bytes. Copying it copies a pointer, and nothing here allocates.

Each step checks what it touches: lengths, type bytes, terminators and UTF-8. Fields you don't
reach aren't checked, so call [`RawDocument.validate`](rawdocument.html#rawdocument-validate) first if that matters.

<h2 id="rawdocument-to-document">RawDocument.to_document</h2>

```rust
pub fn RawDocument.to_document(d: RawDocument) -> Document fails { Error }
```

Copies the document out, with the default limits on depth and number of values.

<h2 id="rawdocument-new">RawDocument.new</h2>

```rust
pub fn RawDocument.new(bytes: [u8]) -> RawDocument fails { Error }
```

Wraps `bytes`, which must hold exactly one document.

<h2 id="rawdocument-bytes">RawDocument.bytes</h2>

```rust
pub fn RawDocument.bytes(d: RawDocument) -> [u8]
```

The whole document, length prefix included.

<h2 id="rawdocument-iter">RawDocument.iter</h2>

```rust
pub fn RawDocument.iter(d: RawDocument) -> RawIter
```

<h2 id="rawdocument-get">RawDocument.get</h2>

```rust
pub fn RawDocument.get(d: RawDocument, key: str) -> Option<RawValue> fails { Error }
```

The first field called `key`. Fails if the bytes before it are malformed.

<h2 id="rawdocument-validate">RawDocument.validate</h2>

```rust
pub fn RawDocument.validate(d: RawDocument) fails { Error }
```

Checks the whole document, nested ones included, without allocating.

{% endraw %}
