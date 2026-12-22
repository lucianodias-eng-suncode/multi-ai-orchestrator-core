# multi-ai-orchestrator-core: User guide

## Who it is for

Developers who want several AI providers to share work without colliding. No account or API key: the demo uses simulated providers.

## Get it

Download [multi-ai-orchestrator-core.zip](https://github.com/lucianodias-eng-suncode/multi-ai-orchestrator-core/releases/latest/download/multi-ai-orchestrator-core.zip) and unzip it.

## 1. Run the demo

In the unzipped folder, with Python 3.11 or newer:

```bash
python3 demo.py
```

## 2. Check that it works

Run the tests; the last line must be `OK`.

```bash
python3 -m unittest discover -s tests -t .
```

## 3. Use your own provider

A provider is any function that receives a text and returns a text. See `demo.py` and `orchestrator/engine.py`.

## Good to know

- It is a library, not a website.
- Vendor adapters and API keys are not included.

## Help

Open an issue in this repository or write to contact@digitalprojects.dev.
