# Devpost submission — ORBIT

## Project name
ORBIT: Operational Reliability DSL

## Elevator pitch
A domain-specific language for safer mission-critical operations: declare infrastructure, telemetry, safety policies and recovery drills, then compile and simulate them offline.

## Inspiration
In mission-critical environments, operational knowledge is spread across monitoring rules, runbooks, tickets and the experience of individual engineers. A signal can tell an operator that something is wrong, but it does not necessarily explain the operational context, the safe response or how recovery should be verified.

ORBIT takes inspiration from the operational discipline required in large computing environments and satellite data-reception systems. It asks: what if the operational intent itself could be written in a small, explicit language and checked before it is used?

## What it does
ORBIT is a domain-specific language for operational reliability. An ORBIT program can describe monitored resources, telemetry signals, alert conditions, safety policies, failure drills and recovery runbooks.

The toolchain parses and validates the program, reports semantic and safety issues, compiles supported definitions into Prometheus alert-rule YAML and machine-readable JSON, and generates a Markdown runbook. Its interpreter runs deterministic failure-injection scenarios so a user can see alerts and recovery verification without interacting with production systems.

## How we built it
We designed a compact domain language around operational concepts rather than general-purpose programming constructs. The implementation separates lexical analysis, parsing, semantic validation, compilation and interpretation. The compiler has explicit output backends; the interpreter uses controlled in-memory state for repeatable scenarios. We used Python for the implementation, tests for language and safety behaviour, and GitHub Actions for repeatable validation.

## Challenges we ran into
The main design challenge was balancing readable syntax with enough structure to make programs unambiguous. Operational instructions also carry safety implications: a language that can describe a recovery action should not silently imply that it is safe to execute. We therefore separate descriptive plans from execution and keep the simulator offline. Another challenge was ensuring that compiler outputs and the interpreter agree on identifiers, thresholds and recovery semantics.

## Accomplishments that we're proud of
- A domain-specific syntax aimed at a concrete, meaningful problem.
- A compiler/interpreter pipeline instead of a prompt-only prototype.
- Semantic and safety validation before simulation or compilation.
- Multiple useful outputs from one source program.
- Failure drills that can be demonstrated without touching real infrastructure.
- Examples spanning computing infrastructure and satellite operations.

## What we learned
A good DSL is not just a shorter configuration format. Its value comes from choosing the right domain concepts, enforcing their relationships and making invalid or unsafe intent visible early. We also learned that deterministic simulation is a powerful way to make operational procedures reviewable and teachable.

## What's next for ORBIT
We plan to expand the standard library of operational signals, add richer scenario composition, improve source-level diagnostics, and explore integrations that export reviewed plans to common monitoring and incident-management tools. Any future integration will preserve a review and approval boundary before production action.

## Links
- Source code: https://github.com/brandosabatini/orbit-dsl
- Thumbnail: assets/devpost-thumbnail.png
- Architecture diagram: assets/architecture.png

## Demo video plan
See [DEMO.md](DEMO.md) for a five-minute walkthrough and recording sequence.
