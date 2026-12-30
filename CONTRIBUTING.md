# Contributing to Kraken

Thanks for helping! Kraken is a thin layer: a router, five specialist skills,
setup scripts and docs on top of several open source projects.

## Branches

- `main`: stable, what people install.
- `homo`: staging (homologação). **Open pull requests against `homo`.**
  Changes reach `main` only after they are tested on `homo`.

## Before you open a pull request

1. Describe the real problem you hit: what you asked, what happened, what you expected.
2. Run the test suite and make sure it passes:

   ```bash
   bash tests/run-all.sh
   ```

3. Run the secret scan: `bash scripts/scan-secrets.sh`.
4. Keep one change per pull request.
5. Say whether an AI agent helped write it, and which one.

## Rules

- **No vendored code.** Don't copy code from the projects in `vendor/` into
  Kraken. Improvements to those projects go to their own repositories.
- **Submodule bumps** (`vendor/*`) come in their own pull request, with the
  upstream changelog linked.
- **Skills and guides** are written in Portuguese and say "o usuário". No personal
  names, emails or absolute paths.
- **README changes** go in `tools/build_readmes.py`, never in the README files:
  edit the texts there and run `python tools/build_readmes.py .` to regenerate
  all seven languages. If you can't translate, open the PR anyway and say so.
- **Scripts** must keep working on Windows (PowerShell 7), macOS and Linux, and
  in folders whose path has spaces. Update both `.sh` and `.ps1` versions.
- **Never commit secrets.** See [SECURITY.md](SECURITY.md).

## Code of conduct

By participating you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).
