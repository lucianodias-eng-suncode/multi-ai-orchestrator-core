# Contributing

Thank you for looking at this project. It is small on purpose, so changes are reviewed against the existing tests and the limits written in the README.

## Run the tests locally

Requires Python 3.11 or newer (CI runs 3.13 and 3.14). Docker is optional.

```bash
python3 -m unittest discover -s tests -t .
python3 demo.py
docker compose run --rm --build demo   # optional, Linux CI runs it
```

CI runs the tests and the demo on Linux, macOS and Windows.

## Commits

- One logical change per commit, in English.
- A short imperative subject, no prefixes, as in the history (for example "Add contact address to README").
- Never commit secrets, personal data or generated binaries other than the documented ones.

## Pull requests

- Target `main`. CI must be green on all operating systems.
- Behaviour changes come with a test; a changed limit comes with a README change.
- The core uses the Python standard library only; do not add third-party packages.
- Security issues: do not open a PR or an issue; follow [SECURITY.md](SECURITY.md).
- The maintainer merges with a signed commit, so contributors do not need to sign theirs.

## Conduct

By taking part you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).
