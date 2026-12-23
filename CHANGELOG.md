# Changelog

Versions follow [Semantic Versioning](https://semver.org). Before 1.0, a minor version may contain breaking changes.

## 0.1.0

First release, for Blood 0.0.19.

- Added `Document.from_json_with` for byte, depth and value limits. The default JSON reader also applies the default input budgets.
- Malformed UUID text now returns an error even at multibyte character boundaries. A numeric top-level `$date` field round-trips as a field.
- Lazy reads check the outer bounds and terminator of embedded documents and arrays.
