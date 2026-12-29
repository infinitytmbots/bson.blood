# Security

## Report a vulnerability

[Report it privately on GitHub](https://github.com/infinitytmbots/bson.blood/security/advisories/new). Please don't open an issue or a pull request for it, because everyone can read those.

Tell us the version of bson and of Blood, what someone could do with it, and the smallest code or input that shows it. Leave out real passwords and data.

## Which versions get fixes

The newest release. Fixes come as a new version, and [the changelog](CHANGELOG.md) says what was wrong.

## What counts

For example:

- a document or Extended JSON that crashes the program, never ends, or makes it use far more memory than its size explains
- bytes that aren't valid BSON, and are read as something else without an error

Something in Blood itself goes to [the Blood team](https://github.com/anomalyco/blood). If you aren't sure, report it here.

## What you should know

The package can do nothing but calculate: it has no access to files, the network or the environment. It has no cryptography.

For documents from strangers, set limits: see [untrusted input](docs/untrusted-input.md).
