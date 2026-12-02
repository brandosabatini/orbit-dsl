# Five-minute ORBIT demo script

## Goal

Show a real language toolchain: parse and validate an operational program, compile multiple outputs, simulate a failure, and demonstrate that unsafe intent is rejected. Keep the terminal and source readable. Use only synthetic examples; do not show confidential infrastructure identifiers, production data, credentials or internal configurations.

## 0:00–0:25 — The problem

Say: “Operational knowledge is fragmented. Monitoring tells us something is wrong; runbooks explain what to do; safety policy explains what must not happen. ORBIT puts those operational concepts into one domain-specific language.”

Show the repository README and architecture diagram.

## 0:25–1:10 — The language

Open `examples/cms-resilience.orbit`. Point out the mission, resources, watches, policy, drill and runbook declarations. Explain that the syntax is designed around the operational domain rather than general-purpose programming constructs.

## 1:10–1:50 — Validate and compile

Run:

```bash
python -m orbit validate examples/cms-resilience.orbit
python -m orbit compile examples/cms-resilience.orbit --out build
```

Show the generated `build/prometheus-rules.yml`, `build/execution-plan.json` and `build/runbooks/` files. Explain the lexer → parser → semantic analysis → compiler pipeline.

## 1:50–3:10 — Simulate an incident

Run:

```bash
python -m orbit simulate examples/cms-resilience.orbit --scenario primary_unavailable
```

Show the injected fault, alert transition, selected runbook and drill result. Emphasise that the simulator uses local deterministic fixtures only.

## 3:10–4:05 — Safety validation

Run:

```bash
python -m orbit validate examples/invalid-unsafe.orbit
```

Show the non-zero exit and diagnostic. Explain how the analyser rejects unsafe operational intent before simulation or compilation.

## 4:05–4:40 — A second domain

Run:

```bash
python -m orbit validate examples/satellite-telemetry.orbit
python -m orbit simulate examples/satellite-telemetry.orbit --scenario satellite_link_loss
```

Explain how the same language concepts apply to satellite telemetry reception.

## 4:40–5:00 — Close

Say: “ORBIT makes operational intent explicit, compilable and safer to rehearse. One small language, multiple useful outputs, and no production side effects.”

## Before recording

- Run `python -m unittest discover -s tests -v` and `bash scripts/demo.sh`.
- Copy commands from this file and ensure the installed build still accepts them.
- Use a clean terminal with a large font and close unrelated windows.
- Do not show CERN internal systems, hostnames, data, tickets, credentials or confidential configurations.
- Keep the final video below five minutes.
- Make clear which parts are implemented and which are future roadmap items.
