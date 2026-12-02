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

# Run the standard-library-only test suite
python -m unittest discover -s tests -v

# Validate the computing-infrastructure example
python -m orbit validate examples/cms-resilience.orbit

# Rehearse a monitoring failure using local fixtures
python -m orbit simulate examples/cms-resilience.orbit --scenario primary_unavailable

# Compile Prometheus rules, runbooks and a JSON plan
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

## The language at a glance

```orbit
ORBIT 1.0

mission "Online Data Acquisition Reliability" {
  owner "DAQ Operations";
  environment production;
}

resource prometheus_primary : prometheus {
  role metrics;
  criticality critical;
  endpoint "http://prometheus-primary.example:9090";
  selector "job=\"prometheus-primary\"";
}

watch prometheus_availability {
  target prometheus_primary;
  metric "up";
  when value < 1;
  every 30s;
  sustain 2m;
  severity critical;
  summary "Primary Prometheus endpoint is unreachable";
  action page;
}

policy production_guardrails {
  deny delete_data;
  require_approval change;
  require_simulation all_drills;
}

drill prometheus_primary_failover {
  target prometheus_primary;
  scenario primary_unavailable;
  mode simulate;
  expect secondary_prometheus_healthy;
  within 60s;
}

runbook telemetry_blindness {
  trigger prometheus_availability;
  severity critical;
  step "Check primary host and exporter reachability.";
  step "Verify the secondary Prometheus instance is scraping.";
}
```

The full language reference, grammar and examples are in [`docs/LANGUAGE.md`](docs/LANGUAGE.md).

## Architecture

![ORBIT compiler pipeline](assets/architecture.svg)

1. **Lex** — source text becomes typed tokens with source locations.
2. **Parse** — a recursive-descent parser builds a structured program model.
3. **Analyse** — references, types, required fields and safety invariants are checked.
4. **Interpret** — scenarios are evaluated against deterministic offline fixtures.
5. **Compile** — validated declarations generate Prometheus rules, Markdown runbooks and a JSON plan.

No network connection is made by the compiler or simulator. The Prometheus output is generated as a file; it is not automatically installed or loaded into a monitoring system.

## Example scenarios

- **`primary_unavailable`** — the primary Prometheus endpoint drops; the failover expectation is checked and the related runbook is surfaced.
- **`mimir_replication_loss`** — the simulated Mimir ring falls below its configured member threshold.
- **`satellite_link_loss`** — a ground-segment receiver loses downlink lock; the telemetry-recovery runbook is identified.
- **`healthy`** — baseline operation with no injected fault.

The CMS-style and satellite examples demonstrate that ORBIT is not a wrapper around one product. It is an operations language with adapters that can target different mission-critical domains.

## Install

Python 3.10 or newer is required. There are no runtime dependencies.

```bash
python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
python -m pip install -e .
orbit --version
```

## CLI reference

```text
orbit validate FILE
orbit plan FILE
orbit simulate FILE [--scenario healthy|primary_unavailable|mimir_replication_loss|satellite_link_loss]
orbit compile FILE [--out DIRECTORY]
```

## Safety model and limitations

ORBIT is a **specification, validation and simulation tool**, not an autonomous infrastructure operator.

- Drills must use `mode simulate`; attempts to request live execution are rejected.
- The language has no shell, arbitrary code, HTTP client, SSH client or infrastructure write primitive.
- The analyser blocks policies that attempt to permit destructive capabilities such as `delete_data`.
- Generated Prometheus rules and runbooks must be reviewed and integrated through the operator's normal change-control process.
- The current simulator uses deterministic built-in fixtures. It does not claim to model the timing, topology or failure semantics of a real cluster.
- Prometheus rule syntax is generated from declared metrics, selectors and thresholds; operators remain responsible for validating metric names and selectors against their own environment.

This explicit boundary is intentional: operational rehearsal should be possible without creating another way to accidentally damage production.

## Project status

**Hackathon prototype — ORBIT language version 1.0, compiler package 0.1.0.** The current release focuses on the core language, static validation, offline interpretation and Prometheus/Markdown/JSON backends. See [`docs/ROADMAP.md`](docs/ROADMAP.md) for next steps.

## Contributing

Issues and pull requests are welcome. Read [`CONTRIBUTING.md`](CONTRIBUTING.md) before proposing a language change. Syntax changes should include parser tests, semantic tests, one example and an update to the language reference.

## Acknowledgements

ORBIT is an independent hackathon prototype inspired by operational challenges common to large computing facilities and satellite ground segments. It is not affiliated with or endorsed by CERN, EUMETSAT, Prometheus, Grafana Labs or any other organisation or vendor.

## Author

**Brando Marzio Sabatini** — Computing Infrastructure Engineer and technical author. The project draws on experience in infrastructure observability, Linux operations, hardware lifecycle management and satellite data-centre operations.

## License

MIT. See [`LICENSE`](LICENSE).
