---
title: Structs
description: "Map BSON documents to Blood structs and enums with derive: rename fields, set defaults and leave out empty values."
nav_order: 3
---

# Structs

`@derive(bson.Model)` maps a struct to a document. It also works on enums without payloads, which become strings.

```rust
@derive(Copy, Eq, bson.Model)
enum Plan { Free, Paid }

@derive(Eq, bson.Model)
struct User {
    @bson.Model(rename: "_id")
    id: i32,
    name: str,
    plan: Plan = .Free,
    @bson.Model(skip_none)
    phone: Option<str>,
}

test "docs: structs" {
    let ada = User { id: 1, name: "Ada", plan: .Paid, phone: .None }
    let d = bson.to_document(ada)?
    assert "$d" == r#"{"_id":1,"name":"Ada","plan":"Paid"}"#
    assert bson.from_document<User>(d)? == ada
}
```

- `rename` sets the field's name in the document.
- `skip_none` leaves the field out when it is `.None`. Without it, the document has a null.

When reading:

- Fields the struct doesn't have are ignored.
- A missing `Option` is `.None`, and a field with a default keeps it.
- Any other missing field is an error.

For types that need more than this, implement `bson.Encode` and `bson.Decode`.
