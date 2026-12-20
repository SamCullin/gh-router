# Contributing to gh-router

Contributions are welcome through pull requests. Please open an issue first for a large or user-facing change so the approach can be discussed before implementation.

## Development setup

You need Go 1.23 or newer and the GitHub CLI available on `PATH`.

Run the checks locally from the repository root:

```bash
go test ./...
go test -race ./...
go vet ./...
go build ./cmd/gh-router
```

The project also provides a `Makefile` with `make test`, `make vet`, `make build`, and `make fmt` targets.

## Homebrew releases

On a `vX.Y.Z` tag, GoReleaser publishes the four existing binary archives
and a source archive named `gh-router-X.Y.Z.tar.gz`. The release workflow
checks the source archive against `dist/checksums.txt` and renders
[`packaging/gh-router.rb.in`](packaging/gh-router.rb.in). It uses the existing
`HOMEBREW_TAP_GITHUB_TOKEN` to update `Formula/gh-router.rb` and remove the
old cask in one commit to `SamCullin/homebrew-tap`.

Generate a local preview with GoReleaser v2, jq and shasum in a checkout
with an empty `dist/` directory. GoReleaser archives the committed source.

```bash
goreleaser release --snapshot
bash scripts/homebrew-formula.sh > dist/gh-router.rb
ruby -c dist/gh-router.rb
```

The snapshot does not publish anything. macOS CI points the formula at
the local source archive, installs it in a test tap and runs `brew test`.
The formula calls `make build` with the release version. It requires Go
at build time and the native GitHub CLI at runtime.

## Pull requests

- Keep changes focused and explain the user-facing effect in the pull request description.
- Add or update tests for behaviour changes.
- Update the README or other documentation when commands, configuration, or installation change.
- Do not include tokens, personal GitHub configuration directories, or other credentials in commits or test fixtures.
- Keep the default branch buildable and all required checks passing.

Use Conventional Commits for commit messages, for example `fix: handle repository aliases` or `docs: clarify account setup`.

## Reporting security issues

Please follow [`SECURITY.md`](SECURITY.md) instead of opening a public issue for a vulnerability.
