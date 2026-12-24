# Multi-AI Orchestrator Core

**Documents, English · Português · Français:** [Project brief](multi-ai-orchestrator-core-dec-2026.pdf) · [User manual](docs/multi-ai-orchestrator-core-manual-dec-2026.pdf) · [Quick guide](docs/multi-ai-orchestrator-core-quick-guide-dec-2026.pdf)

**Coordinates several LLM providers on shared resources with exclusive leases, ordered fallback and a tamper-evident audit log. Python standard library, SQLite, Docker.**

[![CI](https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core/actions/workflows/ci.yml) [![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE) ![python](https://img.shields.io/badge/python-%E2%89%A53.11-3776ab) ![dependencies](https://img.shields.io/badge/dependencies-none-brightgreen) ![storage](https://img.shields.io/badge/storage-SQLite-003b57)

Part of the [engineering portfolio index](https://github.com/lucianodias-eng-suncode/suncode-portfolio). This repository is self-contained. Tested in CI on Linux, macOS and Windows, on Python 3.13 and 3.14, plus a Docker run on Linux.

> Quick guide: [Markdown](docs/multi-ai-orchestrator-overview.md)

**User guide:** [English](docs/USER-GUIDE.md)

## Overview

- **Problem:** when several models or agents work on the same resource, two of them can write at once, a provider can fail mid-task, and nobody can prove afterwards what ran.
- **Solution:** a lease per resource so only one worker proceeds, an ordered list of fallback providers, and an audit log where each row is chained to the previous one with SHA-256.
- **Evidence, not claims:** the tests cover a lease race between processes, an expired lease that discards late output, and detection of an edited audit row. The demo runs offline with simulated providers.

## Architecture and stack

Python 3.11+ standard library only (CI runs 3.13 and 3.14), SQLite for leases and the audit log, a Dockerfile and `compose.yaml` for the demo. A provider is any `Callable[[str], str]`; vendor adapters are deliberately not included, so there is no SDK or API-key dependency.

```mermaid
sequenceDiagram
  participant O as Orchestrator
  participant S as Store (SQLite)
  participant A as Primary
  participant B as Fallback
  O->>S: acquire(resource)
  O->>A: prompt
  A--xO: error or timeout
  O->>S: record FAILED
  O->>B: prompt
  B-->>O: output
  O->>S: still holding the lease?
  O->>S: record SUCCESS + SHA-256
  O->>S: release
```

Modules: `orchestrator/engine.py` (`Orchestrator`, `Task`, fallback and lease checks) and `orchestrator/store.py` (`Store`: `acquire`, `holds`, `release`, `record`, `verify_chain`, `report`).

## Local Quick Demo

**Project type:** a Python library (no website, no server). The demo is a script that runs offline with simulated providers: no API keys, no network.

```bash
python3 demo.py
```

Expected output:

```text
1) Fallback
   secondary answered after the primary failed
2) Exclusive lease
   blocked: 'state.json' is leased by 'agent-a'
3) Audit
   resource=routes.json agent=primary attempts=1 successes=0
   resource=routes.json agent=secondary attempts=1 successes=1
   hash chain intact: True
```

It shows an ordered fallback after a simulated rate limit, a second worker blocked by an exclusive lease, and the audit report with a verified hash chain. Requires Python 3.11+.

## Run and verify locally

Requires Python 3.11+ locally, or Docker. No API keys or cloud account needed.

```bash
git clone https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core && cd multi-ai-orchestrator-core
python3 -m unittest discover -s tests -t . && python3 demo.py
docker compose run --rm --build demo   # the offline demo in a container, no network
```

| Claim | Evidence |
|---|---|
| Only one process wins a lease | [`tests/test_orchestrator.py`](tests/test_orchestrator.py): `test_only_one_process_wins_the_lease` |
| Late results are discarded | same file: `test_expired_lease_discards_output` |
| Edited audit rows are detected | same file: `test_tampering_breaks_the_chain` |

A provider is any `Callable[[str], str]`:

```python
engine.register("my-model", lambda prompt: client.generate(prompt))
```

Vendor adapters are deliberately not included, so the core has no SDK or API-key dependency.

## Security and governance

- No secrets, no network calls and no third-party packages in the core. The container image runs as `nobody`.
- The audit log is tamper-evident, not tamper-proof: `verify_chain()` detects edited rows.

## Limits

One host, one database file. Multiple hosts need a networked coordinator. The hash chain does not detect a truncated tail unless the last hash is stored elsewhere.

## Demo and next steps

- **Live demo:** none. It is a library; the offline demo (`demo.py`) is the demonstration.
- **Not implemented yet:** a networked coordinator for several hosts, storing the last chain hash outside the database, adapters for specific model vendors.

## Project documentation

- [Architecture decisions](docs/adr/0001-key-architecture-decisions.md)
- [Contributing](CONTRIBUTING.md) and [Code of Conduct](CODE_OF_CONDUCT.md)
- [Security policy](SECURITY.md)

## Contact

contact@digitalprojects.dev
