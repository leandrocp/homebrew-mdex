# homebrew-mdex

Homebrew tap for the [mdex](https://github.com/leandrocp/mdex_cli) CLI.

```sh
brew trust --tap leandrocp/mdex
brew tap leandrocp/mdex
brew install mdex
```

The formula installs the prebuilt, checksummed archive from the matching
[mdex GitHub Release](https://github.com/leandrocp/mdex_cli/releases).

The [Update formula workflow](../../actions/workflows/update-formula.yml) checks
weekly on Mondays at 06:23 UTC for a newer stable release. It verifies all four
archives against their SHA-256 files, then installs and tests the candidate on
macOS and Linux, on both Intel and ARM runners, before committing it with this
tap's `GITHUB_TOKEN`. No cross-repository credential is needed.

Use **Run workflow** on `main` to retry a failed update. An incomplete release or
failed verification leaves the formula unchanged and fails the Actions run;
the next scheduled check tries again. A version already installed in the tap,
or an older one, produces no commit. Concurrent updates are serialized, and a
push fails rather than overwriting changes made while the candidate was tested.
