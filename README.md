# homebrew-tap

Homebrew formulae for tools by [marselnenaj](https://github.com/marselnenaj), starting with [Tachyon](https://github.com/marselnenaj/tachyon).

## Supported Platforms

| OS | Architecture | Support |
| --- | --- | --- |
| macOS | Apple Silicon (`arm64`) | Prebuilt release binary |
| macOS | Intel (`x86_64`) | Not supported via prebuilt binary (build from source with Cargo) |
| Linux | `x86_64` (musl static) | Prebuilt release binary |
| Linux | `arm64` / `aarch64` (musl static) | Prebuilt release binary |

## Install

```sh
brew install marselnenaj/tap/tachyon
```

Or tap first and install:

```sh
brew tap marselnenaj/tap
brew install tachyon
```

## Upgrade

```sh
brew update
brew upgrade marselnenaj/tap/tachyon
```

## Uninstall

```sh
brew uninstall tachyon
brew untap marselnenaj/tap
```

## Verify Checksums and Formula

All release downloads use HTTPS URLs on `github.com` pinned with SHA-256 digests matching the upstream `SHA256SUMS` release asset.

```sh
brew cat marselnenaj/tap/tachyon
brew test marselnenaj/tap/tachyon
```

To validate formula syntax and structure locally from a checkout of this repository:

```sh
ruby -c Formula/*.rb
ruby scripts/validate_formulae.rb
```

## Troubleshooting

- **Intel macOS (`x86_64`):** Prebuilt macOS binaries are published for Apple Silicon (`arm64`) only. On Intel Macs, build directly from source with `cargo install --git https://github.com/marselnenaj/tachyon`.
- **Stale tap metadata:** Run `brew update` before retrying `brew upgrade`.

## License

[MIT](LICENSE)
