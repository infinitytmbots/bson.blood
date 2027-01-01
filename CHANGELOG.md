# Changelog

## 0.1.6

Updated the toolchain to Blood 0.0.30. The public API, BSON format and Extended JSON are unchanged.

## 0.1.5

For Blood 0.0.28.

- A `Double` from 2^63 up to 2^64 now reads as a `u64`. Before, it failed with `OutOfRange`.

## 0.1.4

For Blood 0.0.26. Nothing that worked before has changed.

- `RawDocument.get_path` follows dotted paths through documents and arrays. `get` still treats dots literally.
- `RawDocument.parse_prefix` borrows the first document from a larger buffer. `RawDocument.count` counts fields at the current level, including duplicates.
- `RawValue.as_binary` exposes the subtype and payload without copying.

## 0.1.3

For Blood 0.0.25. Extended JSON now hands the output buffer to the string conversion and checks double literals without copying them. The public API and BSON format are unchanged.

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
