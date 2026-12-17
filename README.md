# Multi-AI Orchestrator Core

[![CI](https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core/actions/workflows/ci.yml/badge.svg)](https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core/actions/workflows/ci.yml)

Part of the [engineering portfolio index](https://github.com/lucianodias-eng-suncode/suncode-portfolio). This repository is self-contained.

Coordinates several LLM providers working on shared resources: **exclusive leases**, **ordered fallback** and a **hash-chained audit log** in SQLite. Python standard library only.

Tested in CI on Linux, macOS and Windows.

## Verify in two minutes

```bash
git clone https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core && cd multi-ai-orchestrator-core
python3 -m unittest discover -s tests -t . && python3 demo.py
```

No API keys or cloud account needed.

| Claim | Evidence |
|---|---|
| Only one process wins a lease | [`tests/test_orchestrator.py`](tests/test_orchestrator.py): `test_only_one_process_wins_the_lease` |
| Late results are discarded | same file: `test_expired_lease_discards_output` |
| Edited audit rows are detected | same file: `test_tampering_breaks_the_chain` |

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

## Run in a container

Requires Python 3.11+ locally (CI runs 3.13), or Docker:

```bash
docker compose run --rm --build demo   # the offline demo, no network
```

## Plugging in a real model

A provider is any `Callable[[str], str]`:

```python
engine.register("my-model", lambda prompt: client.generate(prompt))
```

Vendor adapters are deliberately not included, so the core has no SDK or API-key dependency.

## Design decisions

- **Atomic check-and-set** with `BEGIN IMMEDIATE`, verified by a multi-process test.
- **Tokenised leases with TTL**: only the holder releases, and a result arriving after expiry is discarded.
- **Hash chain**: edited or removed rows are detected by `verify_chain()`.

## Limits

One host, one database file. Multiple hosts need a networked coordinator. The hash chain does not detect a truncated tail unless the last hash is stored elsewhere.

## Contact

contact@digitalprojects.dev
