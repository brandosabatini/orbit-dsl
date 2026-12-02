# ORBIT
## Operational Reliability Blueprint & Incident Toolkit

**A domain-specific language for describing, validating and rehearsing safe operational procedures for mission-critical systems.**

ORBIT gives infrastructure and mission-operations engineers a compact way to declare resources, telemetry watches, safety policies, failure drills and recovery runbooks. Its compiler turns those declarations into actionable artefacts; its interpreter runs deterministic, offline scenarios so teams can rehearse failure and recovery without touching production systems.

> **Core idea:** Make operational intent executable, inspectable and safer before anyone executes a real change.

## Why ORBIT?

Operational procedures are often scattered across monitoring rules, runbooks, tickets and the memories of experienced engineers. ORBIT brings those concerns into one explicit, reviewable program.

It is inspired by the practical needs of high-availability computing and Earth-observation data reception: a monitoring signal is useful only when the team understands its operational meaning, the safe response and how recovery is verified.

## Capabilities

- **Purpose-built syntax** for resources, signals, policies, drills and runbooks.
- **Lexer and parser** that turn source text into a structured representation.
- **Semantic validation** for duplicate identifiers, unknown references, invalid thresholds and unsafe plans.
- **Safety analysis** for approval requirements, prohibited actions and recovery verification.
- **Interpreter** for deterministic failure-injection simulations.
- **Compiler outputs** including Prometheus alert rules, JSON execution plans and Markdown runbooks.
- **Developer experience** with diagnostics, examples, tests and editor support.
- **Offline by design:** no production credentials, no live infrastructure control and no destructive execution.

## Quick start

Requirements: Python 3.10 or later. No third-party runtime dependencies are required for the core CLI.

```bash
git clone https://github.com/brandosabatini/orbit-dsl.git
cd orbit-dsl
python -m venv .venv
source .venv/bin/activate
pip install -e .
orbit --help
```

If you prefer not to install the package, run the CLI from the repository using the documented module invocation in `docs/USAGE.md`.

## A taste of the language

```orbit
orbit "CMS online cluster" {
  resource prometheus_pair {
    kind: monitoring
    criticality: critical
    replicas: 2
  }

  watch scrape_health {
    target: prometheus_pair
    signal: up
    when: below 1
    for: 2m
    severity: critical
    alert: "PrometheusScrapeUnavailable"
  }

  policy safe_recovery {
    require_approval: true
    verify_recovery: true
    prohibit: [production_write, credential_access]
  }

  drill prometheus_loss {
    inject: scrape_health
    expect: alert_firing
    recover: restart_standby
    verify: scrape_health
  }
}
```

Consult `examples/` for the actual syntax supported by the current implementation. The example above is an illustrative overview, not a promise that every keyword is implemented.

## Architecture

```text
.orbit source
     |
     v
 Lexer -> Parser -> AST
                  |
                  v
            Semantic analyser
                  |
          +-------+--------+
          |                |
          v                v
       Compiler         Interpreter
          |                |
    +-----+------+         v
    |     |      |   Deterministic
 Prometheus JSON  Markdown simulation
   rules  plan   runbook
```

See `docs/ARCHITECTURE.md` and `assets/architecture.png`.

## Demonstrations

- `examples/cms_cluster.orbit` — high-availability monitoring for a computing cluster.
- `examples/satellite_downlink.orbit` — satellite telemetry and downlink operations.
- `examples/` — additional negative and safety cases.

Use `orbit validate`, `orbit compile` and `orbit simulate` as shown in `docs/USAGE.md`. Generated files go to a local output directory; no live services are contacted.

## Outputs

| Backend | Purpose |
|---|---|
| Prometheus YAML | Export alert-rule definitions for a monitoring stack |
| JSON | Machine-readable execution and validation plan |
| Markdown | Operator-facing incident and recovery runbook |

## Safety model

ORBIT is a planning, validation and rehearsal tool. It does not execute shell commands, make API calls to infrastructure, change monitoring systems or restart services. A drill changes only the in-memory simulation state. Generated alerts and runbooks are artefacts for human review.

## Project structure

```text
.
├── assets/                 # Thumbnail and architecture visuals
├── docs/                   # Language reference, architecture and demo notes
├── examples/               # Computing and satellite operational programs
├── orbit/                  # Lexer, parser, AST, validation, compiler, interpreter
├── tests/                  # Automated tests
├── vscode-orbit/           # VS Code language support
├── scripts/                # Demo and publishing helpers
├── .github/workflows/      # CI
├── pyproject.toml
├── LICENSE
└── README.md
```

The exact tree may evolve as the implementation develops. Start with `docs/USAGE.md` for commands verified by the current release.

## Development

```bash
python -m pytest -q
```

Run the examples and inspect generated outputs before recording a demonstration. See `CONTRIBUTING.md`.

## Hackathon

Built for **Syntax Summit**. The design prioritises language innovation, compiler/interpreter implementation, operational relevance and a clear developer experience.

## Author

**Brando Marzio Sabatini** — Computing Infrastructure Engineer and technical author, with experience in mission-critical computing, observability and satellite data-centre operations.

- GitHub: [@brandosabatini](https://github.com/brandosabatini)
- Project: [ORBIT DSL](https://github.com/brandosabatini/orbit-dsl)

## License

MIT. See [LICENSE](LICENSE).
