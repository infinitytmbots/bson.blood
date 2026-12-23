---
title: Value
description: "bson.Value in Blood: any BSON value."
parent: Reference
nav_order: 9
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# Value

<a id="value"></a>

```rust
pub enum Value {
    Double(f64),
    Str(str),
    Document(Document),
    Array(Vec<Value>),
    Binary(Binary),
    Undefined,
    ObjectId(ObjectId),
    Bool(bool),
    DateTime(DateTime),
    Null,
    Regex(Regex),
    DbPointer(DbPointer),
    JavaScript(str),
    Symbol(str),
    CodeWithScope(CodeWithScope),
    Int32(i32),
    Timestamp(Timestamp),
    Int64(i64),
    Decimal128(Decimal128),
    /// Sorts before every other value.
    MinKey,
    /// Sorts after every other value.
    MaxKey,
}
```

Any BSON value.

Text and bytes are owned. Two values are equal when their types and contents match, so `1` as
an `Int32` isn't equal to `1` as an `Int64`. `NaN` equals `NaN`.

<h2 id="value-to-json">Value.to_json</h2>

```rust
pub fn Value.to_json(v: Value) -> str
```

The value as relaxed Extended JSON.

<h2 id="value-kind">Value.kind</h2>

```rust
pub fn Value.kind(v: Value) -> Kind
```

<h2 id="value-is-null">Value.is_null</h2>

```rust
pub fn Value.is_null(v: Value) -> bool
```

<h2 id="value-as-bool">Value.as_bool</h2>

```rust
pub fn Value.as_bool(v: Value) -> Option<bool>
```

<h2 id="value-as-i64">Value.as_i64</h2>

```rust
pub fn Value.as_i64(v: Value) -> Option<i64>
```

An `Int32` or `Int64`.

<h2 id="value-as-f64">Value.as_f64</h2>

```rust
pub fn Value.as_f64(v: Value) -> Option<f64>
```

A `Double`, or an `Int32`.

<h2 id="value-as-str-view">Value.as_str_view</h2>

```rust
pub fn Value.as_str_view(v: Value) -> Option<view str>
```

Borrows the text of a `Str`.

<h2 id="value-as-object-id">Value.as_object_id</h2>

```rust
pub fn Value.as_object_id(v: Value) -> Option<ObjectId>
```

<h2 id="value-as-date-time">Value.as_date_time</h2>

```rust
pub fn Value.as_date_time(v: Value) -> Option<DateTime>
```

<h2 id="value-as-document">Value.as_document</h2>

```rust
pub fn Value.as_document(v: Value) -> Option<view Document>
```

Borrows a nested document.

<h2 id="value-as-array">Value.as_array</h2>

```rust
pub fn Value.as_array(v: Value) -> Option<[Value]>
```

Borrows the items of an `Array`.

<h2 id="value-to">Value.to</h2>

```rust
pub fn Value.to<T: Decode>(v: Value) -> T from {} fails { Error }
```

The value as a `T`, converting numbers when nothing is lost.

<h2 id="dbpointer">DbPointer</h2>

```rust
@derive(Eq, Show)
pub struct DbPointer {
    /// The database and collection, such as `shop.orders`.
    pub target: str,
    pub id: ObjectId,
}
```

A reference to a document in another collection. Deprecated by MongoDB.

<h2 id="codewithscope">CodeWithScope</h2>

```rust
@derive(Eq)
pub struct CodeWithScope {
    pub code: str,
    pub scope: Document,
}
```

JavaScript with the variables it closes over. Deprecated by MongoDB.

<h2 id="regex-new">Regex.new</h2>

```rust
pub fn Regex.new(pattern: str, options: str) -> Regex
```

<h2 id="regex">Regex</h2>

```rust
@derive(Eq, Show)
pub struct Regex {
    pub pattern: str,
    /// Letters such as `i` and `m`. They are written in alphabetical order, as BSON requires.
    pub options: str,
}
```

A regular expression, as MongoDB stores it. This package doesn't run them.

{% endraw %}
