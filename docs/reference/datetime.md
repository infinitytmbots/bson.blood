---
title: DateTime
description: "bson.DateTime in Blood: milliseconds since 1970 in UTC."
parent: Reference
nav_order: 2
---

<!-- Written by .github/scripts/api_docs.py. Change the comments in the code instead. -->

{% raw %}

# DateTime

<a id="datetime"></a>

```rust
@derive(Copy, Eq, Ord, Hash)
pub struct DateTime {
    // private fields
}
```

Milliseconds since 1970 in UTC. Reaches about 292 million years either way, far past the range
of `std.time.Timestamp`.

<h2 id="datetime-from-millis">DateTime.from_millis</h2>

```rust
pub fn DateTime.from_millis(ms: i64) -> DateTime
```

<h2 id="datetime-millis">DateTime.millis</h2>

```rust
pub fn DateTime.millis(d: DateTime) -> i64
```

Milliseconds since 1970, negative before it.

<h2 id="datetime-from-time">DateTime.from_time</h2>

```rust
pub fn DateTime.from_time(t: std.time.Timestamp) -> DateTime
```

Drops anything finer than a millisecond, rounding towards the past.

<h2 id="datetime-to-time">DateTime.to_time</h2>

```rust
pub fn DateTime.to_time(d: DateTime) -> Option<std.time.Timestamp>
```

The same instant as a `std.time.Timestamp`, or `.None` outside the years 1678 to 2261.

<h2 id="datetime-to-rfc3339">DateTime.to_rfc3339</h2>

```rust
pub fn DateTime.to_rfc3339(d: DateTime) -> str
```

RFC 3339 in UTC, such as `2012-12-24T12:15:30.501Z`. Whole seconds have no fraction. Years
outside 0 to 9999 get a sign, which RFC 3339 has no form for.

<h2 id="datetime-parse-rfc3339">DateTime.parse_rfc3339</h2>

```rust
pub fn DateTime.parse_rfc3339(text: str) -> DateTime fails { Error }
```

Reads RFC 3339 with a zone, such as `2012-12-24T12:15:30.501Z` or `...+01:00`. Digits past the
millisecond are checked, then dropped. Years run from 0000 to 9999.

<h2 id="timestamp-to-u64">Timestamp.to_u64</h2>

```rust
pub fn Timestamp.to_u64(t: Timestamp) -> u64
```

`time` in the high half and `increment` in the low half, as stored.

<h2 id="timestamp-from-u64">Timestamp.from_u64</h2>

```rust
pub fn Timestamp.from_u64(bits: u64) -> Timestamp
```

<h2 id="timestamp">Timestamp</h2>

```rust
@derive(Copy, Eq, Ord, Hash, Show)
pub struct Timestamp {
    /// Seconds since 1970.
    pub time: u32,
    /// Orders operations within the same second.
    pub increment: u32,
}
```

MongoDB's internal timestamp, used by the oplog and transactions. For dates, use [`DateTime`](datetime.html#datetime).

{% endraw %}
