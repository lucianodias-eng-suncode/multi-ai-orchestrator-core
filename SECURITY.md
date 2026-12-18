# Security

## Reporting a vulnerability

Report it privately to contact@digitalprojects.dev. Please include the steps to reproduce, the affected commit and the impact you see. Do not open a public issue first. Reports are answered in good faith. There is no bug bounty program.

## Supported versions

Only the latest commit on `main` is maintained. There are no tagged releases.

## Scope

In scope: The code in `orchestrator/` (lease acquisition and release, ordered fallback, hash-chained audit log) and the container definition (`Dockerfile`, `compose.yaml`).

Out of scope (documented limits, not vulnerabilities):

- Use across several hosts: the core coordinates processes on one host and one database file, as the README says.
- A truncated tail or a fully rewritten audit log: `verify_chain()` detects edited or removed rows only, unless the last hash is stored elsewhere.

## Design

No third-party packages and no network access in the core. Leases are tokenised and expire; a result that arrives after expiry is discarded. The audit log chains each row to the previous one with SHA-256. The container runs as the unprivileged user `nobody`.
