---
title: Get started
description: "Install the BSON library for the Blood programming language, and encode and decode your first document."
nav_order: 1
permalink: /
---

# bson

This [Blood](https://blood-lang.org/) package reads and writes [BSON](https://bsonspec.org) and MongoDB Extended JSON. You can work with documents in memory without a database. Use [mongo](https://infinitytmbots.github.io/mongo.blood/) to connect to a server.

## Install

Use Blood 0.0.21 for this release. The compiler is in pre-alpha and can introduce breaking changes.

```sh
blood pkg add github:infinitytmbots/bson.blood@v0.1.1 --name bson
blood pkg lock
```

The package has no dependencies and requests no capabilities.

## First program

Save this as `main.blood` in a package named `app`.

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

Run `blood run` to print `Ada: {"name":"Ada","born":1815}`. The `i32` suffix selects a 32-bit BSON integer.

## Working with documents

[Look up a field](documents.html), [decode a struct](structs.html) or [convert a document to Extended JSON](extended-json.html). For data from a file or a request, see [input limits](untrusted-input.html).

[API reference](reference/)
