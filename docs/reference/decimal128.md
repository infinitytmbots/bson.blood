---
title: Decimal128
description: "bson.Decimal128 in Blood: a decimal number with up to 34 digits and an exponent from -6176 to 6111."
parent: Reference
nav_order: 3
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# Decimal128

<a id="decimal128"></a>

```rust
@derive(Copy, Eq, Hash)
pub struct Decimal128 {
    // private fields
}
```

A decimal number with up to 34 digits and an exponent from -6176 to 6111.

It keeps trailing zeros, so `1.0` and `1.00` are different values here, though MongoDB's
queries treat them as equal. For arithmetic, convert it to a type made for that.

<h2 id="decimal128-nan">Decimal128.NAN</h2>

```rust
pub const Decimal128.NAN: Decimal128 = Decimal128 { high: 0x7c00_0000_0000_0000, low: 0 }
```

<h2 id="decimal128-infinity">Decimal128.INFINITY</h2>

```rust
pub const Decimal128.INFINITY: Decimal128 = Decimal128 { high: 0x7800_0000_0000_0000, low: 0 }
```

<h2 id="decimal128-neg-infinity">Decimal128.NEG_INFINITY</h2>

```rust
pub const Decimal128.NEG_INFINITY: Decimal128 = Decimal128 { high: 0xf800_0000_0000_0000, low: 0 }
```

<h2 id="decimal128-from-bits">Decimal128.from_bits</h2>

```rust
pub fn Decimal128.from_bits(hi: u64, lo: u64) -> Decimal128
```

The value whose IEEE 754 bits (binary integer coding) are `hi` and `lo`.

<h2 id="decimal128-hi">Decimal128.hi</h2>

```rust
pub fn Decimal128.hi(d: Decimal128) -> u64
```

The high 64 bits.

<h2 id="decimal128-lo">Decimal128.lo</h2>

```rust
pub fn Decimal128.lo(d: Decimal128) -> u64
```

The low 64 bits.

<h2 id="decimal128-is-nan">Decimal128.is_nan</h2>

```rust
pub fn Decimal128.is_nan(d: Decimal128) -> bool
```

<h2 id="decimal128-is-infinite">Decimal128.is_infinite</h2>

```rust
pub fn Decimal128.is_infinite(d: Decimal128) -> bool
```

<h2 id="decimal128-is-negative">Decimal128.is_negative</h2>

```rust
pub fn Decimal128.is_negative(d: Decimal128) -> bool
```

True for every value with a minus sign, `-0` included.

<h2 id="decimal128-from-u64">Decimal128.from_u64</h2>

```rust
pub fn Decimal128.from_u64(n: u64) -> Decimal128
```

<h2 id="decimal128-from-i64">Decimal128.from_i64</h2>

```rust
pub fn Decimal128.from_i64(n: i64) -> Decimal128
```

<h2 id="decimal128-parse">Decimal128.parse</h2>

```rust
pub fn Decimal128.parse(text: str) -> Decimal128 fails { Error }
```

Reads decimal text such as `12.50`, `1E-7`, `NaN` or `-Infinity`, in either case.

Fails instead of rounding: text with more than 34 significant digits, or an exponent out of
range, is refused. Trailing zeros are kept when they fit.

<h2 id="decimal128-to-u64">Decimal128.to_u64</h2>

```rust
pub fn Decimal128.to_u64(d: Decimal128) -> Option<u64>
```

The value as an integer, or `.None` if it has a fraction or doesn't fit.

<h2 id="decimal128-to-i64">Decimal128.to_i64</h2>

```rust
pub fn Decimal128.to_i64(d: Decimal128) -> Option<i64>
```

The value as an integer, or `.None` if it has a fraction or doesn't fit.

<h2 id="decimal128-to-f64">Decimal128.to_f64</h2>

```rust
pub fn Decimal128.to_f64(d: Decimal128) -> f64
```

The nearest `f64`. Past its range this is an infinity or zero.

{% endraw %}
