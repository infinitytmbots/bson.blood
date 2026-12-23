---
title: Get started
description: "Install the BSON library for the Blood programming language, and encode and decode your first document."
nav_order: 1
permalink: /
---

# bson

MongoDB's document format for the [Blood](https://blood-lang.org) programming language. It reads and writes [BSON](https://bsonspec.org) and Extended JSON, and maps documents to your own structs. To talk to a MongoDB server, use [mongo](https://infinitytmbots.github.io/mongo.blood/), which is built on it.

{: .warning }
> Blood is early pre-alpha and will change a lot, with no backward compatibility before 1.0.
> This version is built and tested with Blood 0.0.19.

## Install

```sh
blood pkg add github:infinitytmbots/bson.blood@v0.1.0 --name bson
blood pkg lock
```

It has no dependencies and needs no capabilities.

## First program

```rust
namespace app

pub fn main() fails { std.sys.IoError, bson.Error } {
    provide { std.sys.Host } {
        let ada = bson.doc().with("name", "Ada").with("born", 1815i32)
        let bytes = ada.to_bytes()?
        let back = bson.Document.from_bytes(bytes)?
        std.sys.Stdio.write_out("${back.get<str>("name")?}: $back\n")?
    }
}
```

It prints `Ada: {"name":"Ada","born":1815}`.

Number literals need a type, as in `1815i32`, because BSON has several kinds of number.

## Where next

- [Documents](documents.html): build them and look things up
- [Structs](structs.html): map documents to your own types
- [Extended JSON](extended-json.html)
- [Untrusted input](untrusted-input.html): limits for data you didn't write
- [Reference](reference/): every public function and type
