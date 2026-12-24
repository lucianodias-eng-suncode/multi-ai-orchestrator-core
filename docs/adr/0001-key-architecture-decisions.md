# ADR 0001: Key architecture decisions

- Status: Accepted
- Date: 18 December 2026
- Scope: records decisions that are already present in the code, the tests and the CI of this repository on this date. It does not propose anything new.

## Context

Several model providers may work on the same resource. Two workers must not act at once, a provider may fail midway, and the sequence of events should be checkable afterwards.

## Decisions

1. **Python standard library only, SQLite for state.** `orchestrator/store.py` uses `sqlite3`. The core needs no vendor SDK and no API key. Cost: it coordinates processes on one host and one database file, and is not a distributed lock.
2. **Atomic check-and-set with `BEGIN IMMEDIATE`.** Every store operation runs in one transaction with a single writer. Evidence: `test_only_one_process_wins_the_lease` uses several processes.
3. **Tokenised leases with a time to live.** `acquire` deletes expired leases, refuses a held resource (`LeaseHeld`) and returns a random token. Only the holder of the token can release.
4. **Discard late results.** After a provider answers, `run` checks `holds`. If the lease expired, it records `LEASE_LOST` and raises `LeaseLost` instead of returning the output. Evidence: `test_expired_lease_discards_output`.
5. **Ordered fallback.** `Task.providers` lists providers by preference. Any exception from one is recorded as `FAILED` with the exception class name, and the next provider runs. If all fail, `AllProvidersFailed` is raised. The lease is released in a `finally` block.
6. **Hash-chained audit log.** Each event stores the previous hash and its own SHA-256 over the previous hash and all fields. `verify_chain()` detects edited or removed rows (`test_tampering_breaks_the_chain`). It cannot detect a truncated tail or a fully rewritten log unless the last hash is stored elsewhere.
7. **A provider is any `Callable[[str], str]`.** Vendor adapters are deliberately not included.
8. **Offline demo and container.** `demo.py` uses simulated providers. The image is built from `python:3.15-slim` pulled from the public ECR mirror and runs as `nobody`. CI runs the tests and the demo on Linux, macOS and Windows with Python 3.13 and 3.14, and the Docker demo on Linux.

## Consequences

- Dependency-free and easy to audit.
- Multiple hosts need a networked coordinator, which is not implemented.
