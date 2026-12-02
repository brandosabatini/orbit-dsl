# Five-minute ORBIT demo script

## Recording goal
Show that ORBIT is a language with a real toolchain, not just a concept or a static dashboard. Keep the terminal, source file and generated outputs readable. Record a clean terminal session with no private infrastructure names, tokens or internal hostnames.

## 0:00–0:25 — The problem
Say: “Operational reliability knowledge is fragmented. Monitoring tells us something is wrong; runbooks explain what to do; safety policy explains what must not happen. ORBIT puts those pieces into one declarative language.”

Show the README title and the architecture diagram.

## 0:25–1:10 — Read the language
Open `examples/cms_cluster.orbit`. Point out resource, watch, policy and drill declarations. Explain that the syntax is designed around the operational domain.

## 1:10–1:50 — Validate and compile
Run the exact validation and compile commands from `docs/USAGE.md`. Show a successful validation, then inspect generated Prometheus YAML and JSON. Briefly explain the compiler stages.

## 1:50–3:10 — Simulate an incident
Run the example failure drill using the exact command from `docs/USAGE.md`. Show the injected fault, alert transition, selected recovery procedure and verification result. Emphasise that the simulator uses local in-memory state only.

## 3:10–4:05 — Show safety validation
Run the negative example or invalid-program fixture documented in `docs/USAGE.md`. Show the diagnostic and explain how the analyser catches an invalid reference or unsafe policy before execution.

## 4:05–4:40 — Show the second domain
Open the satellite downlink example. Explain that the same language model can describe telemetry reception and recovery, not only compute infrastructure.

## 4:40–5:00 — Close
Say: “ORBIT makes operational intent executable, inspectable and safer to rehearse. One small language, multiple outputs, and no production side effects.”

## Before recording
- Run the full test suite.
- Execute every command you plan to show; copy exact commands from `docs/USAGE.md`.
- Use a clean terminal with a large font.
- Close unrelated windows and hide personal notifications.
- Do not show CERN internal systems, hostnames, addresses, logs, credentials or confidential configurations.
- Keep the final video below five minutes.
