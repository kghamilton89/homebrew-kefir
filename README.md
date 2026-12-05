# Kefir Homebrew tap

Install the current release candidate on macOS:

```sh
brew tap kghamilton89/kefir
brew install kefir
kefir setup
```

Kefir manages routing alongside an existing VPN. Installation adds the CLI;
`kefir setup` guides you through choosing a VPN and routing mode. Device mode
requests administrator authentication to install its protected background helper.

Update with `brew update` and `brew upgrade kefir`. Device-mode users then run
`kefir upgrade` to update the protected helper; browser-mode users run
`kefir restart`.

See the [project](https://github.com/kghamilton89/kefir) for supported platforms,
usage and limitations. The current version is a release candidate, not v1 stable.
The formula uses an immutable source commit and SHA-256 checksum.

Maintainers: use the formula template and release checklist in
[packaging/homebrew](https://github.com/kghamilton89/kefir/tree/main/packaging/homebrew).
