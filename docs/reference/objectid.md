---
title: ObjectId
description: "bson.ObjectId in Blood: a 12-byte identifier: 4 bytes of seconds since 1970, 5 random bytes, and a 3-byte counter."
parent: Reference
nav_order: 6
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# ObjectId

<a id="objectid"></a>

```rust
@derive(Copy, Eq, Hash)
pub struct ObjectId {
    // private fields
}
```

A 12-byte identifier: 4 bytes of seconds since 1970, 5 random bytes, and a 3-byte counter.

<h2 id="objectid-zero">ObjectId.ZERO</h2>

```rust
pub const ObjectId.ZERO: ObjectId = ObjectId { raw: [0u8; 12] }
```

The ObjectId whose bytes are all zero.

<h2 id="objectid-from-bytes">ObjectId.from_bytes</h2>

```rust
pub fn ObjectId.from_bytes(raw: [u8; 12]) -> ObjectId
```

<h2 id="objectid-bytes">ObjectId.bytes</h2>

```rust
pub fn ObjectId.bytes(id: ObjectId) -> [u8; 12]
```

The 12 bytes, in the order they are stored.

<h2 id="objectid-parse">ObjectId.parse</h2>

```rust
pub fn ObjectId.parse(text: str) -> ObjectId fails { Error }
```

Reads 24 hex digits in either case.

<h2 id="objectid-to-hex">ObjectId.to_hex</h2>

```rust
pub fn ObjectId.to_hex(id: ObjectId) -> str
```

24 lowercase hex digits.

<h2 id="objectid-seconds">ObjectId.seconds</h2>

```rust
pub fn ObjectId.seconds(id: ObjectId) -> u32
```

Seconds since 1970 stored in the first four bytes.

<h2 id="objectid-created-at">ObjectId.created_at</h2>

```rust
pub fn ObjectId.created_at(id: ObjectId) -> DateTime
```

When the id was made, to the second.

<h2 id="objectidgenerator-new">ObjectIdGenerator.new</h2>

```rust
pub fn ObjectIdGenerator.new(process: [u8; 5], counter: u32) -> ObjectIdGenerator
```

`process` identifies this process and `counter` is where counting starts (its low 24 bits).

<h2 id="objectidgenerator-next">ObjectIdGenerator.next</h2>

```rust
pub fn ObjectIdGenerator.next(mut g: ObjectIdGenerator, seconds: u32) -> ObjectId
```

The next id for a clock reading in `seconds` since 1970.

<h2 id="objectidgenerator">ObjectIdGenerator</h2>

```rust
pub struct ObjectIdGenerator {
    // private fields
}
```

Makes unique ObjectIds.

Use one generator per process. Its randomness comes from you, so this package needs no
capabilities: pass 5 random bytes and a random counter start.

{% endraw %}
