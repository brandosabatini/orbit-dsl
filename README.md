<div align="center">
  <img src="assets/devpost-thumbnail.png" alt="ORBIT — Operational Reliability Blueprint & Incident Toolkit" width="100%" />
  <br />
  <img src="assets/orbit-mark.svg" alt="ORBIT logo" width="96" />
  <h1>ORBIT</h1>
  <p><strong>Operational Reliability Blueprint &amp; Incident Toolkit</strong></p>
  <p>A domain-specific language for describing, checking and rehearsing the reliability of mission-critical infrastructure.</p>
  <p>
    <img alt="Python 3.10+" src="https://img.shields.io/badge/python-3.10%2B-3776AB?logo=python&logoColor=white" />
    <img alt="No runtime dependencies" src="https://img.shields.io/badge/runtime-zero%20dependencies-16a085" />
    <img alt="Tests" src="https://img.shields.io/badge/tests-26%20passing-6f42c1" />
    <img alt="License MIT" src="https://img.shields.io/badge/license-MIT-2ea44f" />
    <img alt="Syntax Summit 2027" src="https://img.shields.io/badge/Syntax%20Summit-2027-0b7285" />
  </p>
</div>

---

## The problem

Mission-critical environments are described across monitoring rules, dashboards, runbooks, change procedures and engineers' heads. The result is a gap between **what operators expect**, **what monitoring detects**, and **what recovery procedures actually verify**.

ORBIT gives those operational expectations one small, readable language. It lets an engineer declare resources, monitoring conditions, guardrails, failure drills and recovery steps in one specification, then checks and compiles that specification into useful operational artefacts.

## See it in 60 seconds

Run the complete walkthrough with `bash scripts/demo.sh`.

```bash
git clone https://github.com/brandosabatini/orbit-dsl.git
cd orbit-dsl
python -m unittest discover -s tests -v
python -m orbit validate examples/cms-resilience.orbit
python -m orbit simulate examples/cms-resilience.orbit --scenario primary_unavailable
python -m orbit compile examples/cms-resilience.orbit --out build
```

## What ORBIT does

| Capability | What it provides |
|---|---|
| Lexer and parser | Location-aware tokenisation and recursive-descent parsing for ORBIT 1.0 |
| Semantic analyser | Reference checking, required-field validation, duration checks and actionable diagnostics |
| Safety invariants | Rejects live drills and forbidden destructive capabilities; drills must be explicitly simulated |
| Interpreter | Deterministic failure scenarios with alert, runbook and drill outcomes |
| Prometheus backend | Generates Prometheus alerting-rule YAML from `watch` declarations |
| Runbook backend | Generates operator-facing Markdown procedures |
| Execution plan | Emits a normalized JSON representation for downstream tooling |
| Editor support | VS Code TextMate grammar and language configuration |

## Architecture

![ORBIT compiler pipeline](assets/architecture.svg)

1. **Lex** — source text becomes typed tokens with source locations.
2. **Parse** — a recursive-descent parser builds a structured program model.
3. **Analyse** — references, types, required fields and safety invariants are checked.
4. **Interpret** — scenarios are evaluated against deterministic offline fixtures.
5. **Compile** — validated declarations generate Prometheus rules, Markdown runbooks and a JSON plan.

## Example scenarios

- `primary_unavailable` — simulated loss of the primary Prometheus endpoint.
- `mimir_replication_loss` — simulated Mimir ring degradation.
- `satellite_link_loss` — simulated loss of satellite downlink lock.
- `healthy` — baseline operation without injected faults.

## Install

Python 3.10 or newer is required. There are no runtime dependencies.

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install -e .
orbit --version
```

## CLI

```text
orbit validate FILE
orbit plan FILE
orbit simulate FILE [--scenario healthy|primary_unavailable|mimir_replication_loss|satellite_link_loss]
orbit compile FILE [--out DIRECTORY]
```

## Safety model

ORBIT is a specification, validation and simulation tool, not an autonomous infrastructure operator. Drills must use `mode simulate`; the language has no shell, arbitrary code, HTTP client, SSH client or infrastructure write primitive. Generated Prometheus rules and runbooks must be reviewed and integrated through the operator's usual change-control process. Simulations use deterministic fixtures and do not claim to model every real-world failure mode.

## Project status

**Hackathon prototype — ORBIT language version 1.0, compiler package 0.1.0.** The current release focuses on core language parsing, static validation, offline interpretation and Prometheus/Markdown/JSON backends. See [`docs/ROADMAP.md`](docs/ROADMAP.md).

## Submission material

- [Devpost project copy](docs/DEVPOST.md)
- [Field-by-field Devpost setup](docs/DEVPOST-FIELDS.md)
- [Five-minute video script](docs/DEMO.md)
- [Eligibility check](docs/ELIGIBILITY-CHECK.md)

ORBIT is an independent prototype and is not affiliated with or endorsed by CERN, EUMETSAT, Prometheus, Grafana Labs or any other organisation or vendor.

## Author

**Brando Marzio Sabatini** — Computing Infrastructure Engineer and technical author.

## License

MIT. See [`LICENSE`](LICENSE).
