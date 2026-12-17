# Security Policy

## Scope

This repository distributes Homebrew formulae (release URLs and SHA-256 digests) for tools published under `marselnenaj`, including [Tachyon](https://github.com/marselnenaj/tachyon).

## Reporting a Vulnerability

If you discover a security issue in a formula, a checksum mismatch, a tampered release reference, or a vulnerability in the packaged binary:

- **Preferred:** Open a private security advisory on GitHub at <https://github.com/marselnenaj/homebrew-tap/security/advisories/new>.
- **Alternative:** Report upstream binary issues privately via <https://github.com/marselnenaj/tachyon/security/advisories/new>.

Please do **not** open a public issue for undisclosed security vulnerabilities or suspected supply-chain tampering.

## Verification

Every formula in `Formula/` pins HTTPS release URLs on `github.com` alongside full 64-character SHA-256 digests that match the upstream `SHA256SUMS` file published with each release. You can verify any formula locally before installing:

```sh
brew cat marselnenaj/tap/tachyon
```
