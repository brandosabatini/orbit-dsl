# ORBIT architecture

## Pipeline

1. **Source** — a UTF-8 `.orbit` program.
2. **Lexer** — produces tokens with source positions.
3. **Parser** — builds a structured syntax tree.
4. **Semantic analyser** — checks names, references, types, thresholds and policy constraints.
5. **Compiler** — emits supported artefacts such as Prometheus alert rules, a JSON plan and Markdown runbooks.
6. **Interpreter** — evaluates deterministic failure drills against isolated in-memory state.

## Design principles

- Domain-first vocabulary.
- Explicit relationships between resources, watches, policies and drills.
- Early errors with source locations.
- Separation between planning, validation, compilation and simulation.
- Deterministic behaviour for repeatable demonstrations.
- No production-side effects.

## Trust boundary

The interpreter operates only on its own simulation state. The compiler writes local output artefacts. No component is intended to execute generated actions on live infrastructure. Any future live integration must be opt-in, reviewed and protected by external authorisation controls.

## Extensibility

New domains should be expressed through reusable resource kinds, signals, policy rules and output backends rather than hard-coded one-off workflows. The language reference should define every supported syntax form and semantic constraint.
