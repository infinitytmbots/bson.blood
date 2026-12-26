# Changelog

## 0.1.2

Updated the toolchain to Blood 0.0.23. BSON encoding and decoding are unchanged.

## 0.1.1

Updated the toolchain to Blood 0.0.21. BSON encoding and decoding are unchanged.

## 0.1.0

First release for Blood 0.0.19.

- `Document.from_json_with` accepts custom limits on bytes, depth and value count. `Document.from_json` applies the defaults.
- Malformed UUID text now returns an error even at multibyte character boundaries. A numeric `$date` field at the top level stays a field when converting to JSON and back.
- Lazy reads check the outer bounds and terminator of embedded documents and arrays.

---

[Versioning](https://semver.org/) · Minor releases may break compatibility before 1.0.
