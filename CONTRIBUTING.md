# Contributing to ORBIT

Thanks for your interest in ORBIT.

## Development setup

```bash
python -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"
pytest -q
```

## Contribution principles

- Keep the grammar small and explicit.
- Add a positive example and a negative test for every new language feature.
- Preserve deterministic simulations.
- Do not add code paths that execute generated actions on real infrastructure.
- Document diagnostics, semantics and compiler output changes.
- Avoid including private hostnames, production data, credentials or internal configurations.

## Pull requests

Explain the problem, language change, safety impact and tests. Include before/after ORBIT snippets where helpful.
