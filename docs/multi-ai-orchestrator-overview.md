# multi-ai-orchestrator-core

## English

Practical, didactic summary with direct analogies and the essential commands to run it.

**multi-ai-orchestrator-core**

Makes several AIs work in sync.

Quick analogy: The conductor of the orchestra.

Repository: https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core

### What it does / Purpose

A Python library that coordinates several AI providers working on the same resources. It gives each resource an exclusive lease so only one worker proceeds at a time, tries fallback providers in a set order when one fails, and writes an audit log in which every row is chained to the previous one with SHA-256, so any later edit is detected.

### Simple analogy

Think of an orchestra conductor (or a football coach). You have a pianist, a violinist and a drummer (several different AIs). If everyone plays whatever they like whenever they like, it is just noise. The conductor raises the baton and says: "Now it is the piano's turn, then the drums come in", so the music comes out perfectly.

### How to run / Where and commands

- **Where:** Locally (Python 3.11+, standard library only, no API keys) or in Docker/CI.
- **Commands:**

```bash
git clone https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core
cd multi-ai-orchestrator-core
python3 demo.py                              # offline demo with simulated providers
python3 -m unittest discover -s tests -t .   # run the tests
```
