# Devpost submission draft — Syntax Summit

> Before submission: confirm the event's student-only eligibility requirement with the organisers, and ensure the project satisfies the event's project-period rules. See `docs/ELIGIBILITY-CHECK.md`.

## Project name

ORBIT: Operational Reliability DSL

## Elevator pitch

A safety-first DSL that compiles mission-critical monitoring, failure drills and recovery runbooks into validated, testable operational artefacts.

## Inspiration

Mission-critical operations depend on more than healthy servers. Operators need to know what should be monitored, what a failure looks like, which recovery procedure applies, and how recovery should be verified. Yet this intent is often scattered across monitoring rules, dashboards, runbooks and team knowledge.

My experience across computing infrastructure and satellite data-centre operations made this gap especially interesting: monitoring and recovery expectations should be explicit, consistent and testable. ORBIT explores what happens when those expectations become a language of their own.

## What it does

ORBIT (Operational Reliability Blueprint & Incident Toolkit) is a domain-specific language for operational reliability. Engineers describe infrastructure resources, telemetry watches, safety policies, failure drills and recovery runbooks in one readable specification.

The ORBIT toolchain includes:

- A location-aware lexer and recursive-descent parser.
- Semantic analysis for references, required fields and safety invariants.
- An interpreter that evaluates deterministic, offline failure scenarios.
- A compiler that generates Prometheus alerting-rule YAML.
- Markdown incident runbooks and a normalized JSON execution plan.

The prototype is deliberately simulation-only. It does not connect to production infrastructure or execute operational commands.

## How we built it

The compiler and interpreter are implemented in Python 3.10+ using the standard library. The lexer tracks source positions; the parser builds a structured program representation; and semantic analysis checks references and safety rules before interpretation or code generation.

The interpreter evaluates watch conditions against deterministic fixtures for primary monitoring loss, Mimir replication degradation and satellite downlink loss. The compiler emits Prometheus rules, operator-facing Markdown runbooks and a JSON plan. The repository includes automated tests, language documentation, examples, CI and a VS Code TextMate grammar.

## Challenges we ran into

The main challenge was making the language expressive without turning it into another general-purpose automation system. Operational DSLs can become dangerous if they silently permit live actions. ORBIT therefore requires drills to be explicitly simulated and rejects forbidden destructive capabilities.

Another challenge was creating a language useful across domains without becoming vague. The computing-cluster and satellite ground-segment examples share the same core declarations while retaining domain-specific resources and metrics.

## Accomplishments that we're proud of

- Designed a dedicated DSL with a documented grammar and domain vocabulary.
- Implemented a lexer → parser → semantic analyser → interpreter/compiler pipeline.
- Built multiple output backends rather than stopping at parsing or syntax highlighting.
- Added safety invariants that reject live drills and forbidden destructive permissions.
- Demonstrated the same language with computing-cluster and satellite-telemetry examples.
- Kept the runtime dependency-free and covered the core behaviour with automated tests.

## What we learned

A useful DSL is more than convenient syntax. Its value comes from clear semantics, good diagnostics, a reliable intermediate representation and outputs that fit an existing workflow. We also learned that safety boundaries should be part of language design, not an afterthought in documentation.

## What's next for ORBIT

Next steps include stronger validation of generated Prometheus rules, a versioned schema for the JSON plan, richer scenario fixtures, source-mapped diagnostics and VS Code language-server support. Longer term, ORBIT could support read-only integrations and topology-aware blast-radius analysis while preserving its explicit safety model.

## Built with

Python, Domain-Specific Languages, Compiler Design, Interpreter, Prometheus, Observability, Incident Response, Reliability Engineering, VS Code TextMate Grammar, GitHub Actions.

## Links

- **Source code:** https://github.com/brandosabatini/orbit-dsl
- **Demo video:** add the public video URL after recording (maximum five minutes per the challenge page).

## Recommended prize categories

Primary: Most Innovative DSL.

Also relevant: Best Compiler, Best Interpreter and Best Technical Implementation. Do not claim category wins or judging outcomes in the submission.
