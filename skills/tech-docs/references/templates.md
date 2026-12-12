# Templates and document rules

Reference for Step 4 of [`SKILL.md`](../SKILL.md). Read before writing any file under `docs/`.

## Contents

- [Document rules](#document-rules)
- [Index template](#index-template)
- [Architecture template](#architecture-template)
- [Constraints template](#constraints-template)
- [ADR template](#adr-template)

## Document rules

- **One language**: use the locked language from Step 3 across `docs/`.
- **Portability test**: cut any sentence that could move unchanged to another repository, or replace it with a concrete mechanism or path from this repo.
- **Evidence bar**: include numbers (limits, timeouts, budgets) only when a config, test, or comment in the repo states them.
- **Pointers over copies**: link directly to the file or directory that owns the implementation detail instead of summarizing its contents.
- **One home per fact**: keep each non-code fact (boundary, invariant, or decision) under one home heading with a stable anchor; link to that heading with at most a one-line gloss from other docs instead of restating it.
- **Clean structure**: stop heading depth at `h3` and keep skill meta-commentary out of `docs/`.
- **Prose**: delegate all writing and anti-AI-slop rules to the `tech-writing` skill; when `tech-writing` is unavailable, use ASD-STE100 (Simplified Technical English).

## Index template

Writes `docs/README.md`. List only files that exist on disk and cut links to omitted files.

```markdown
# {system name} technical documentation

> Updated on {YYYY-MM-DD}

{One short paragraph stating what the system does and its external scope.}

Code, schemas, configs, and tests are the single source of truth for implementation details. Files here cover only context, boundaries, decisions, and non-obvious constraints.

## Contents

- [architecture.md](architecture.md) - System context, boundaries, and code pointers
- [constraints.md](constraints.md) - Non-obvious invariants, limits, and gotchas
- [decisions/](decisions/) - Architecture Decision Records (ADRs)
```

## Architecture template

Writes `docs/architecture.md`. Omit the Mermaid diagram when a single-unit library or CLI has no external topology worth drawing. Omit any bullet or section with no evidence.

````markdown
# Architecture

## Context

{What the system is for, who or what calls it, and what external systems it depends on.}

```mermaid
graph LR
  Actor[External actor or system] --> System[This system]
  System --> Dep[(External dependency)]
```

## Boundaries and code pointers

| Unit or boundary | Responsibility | Source of truth |
| --- | --- | --- |
| `{unit name}` | `{one-line role}` | `{path/to/entry-or-module}` |

## State and external contracts

- **Owned state**: `{store or cache and path that defines its schema; else cut}`
- **External state**: `{upstream/downstream system and integration path; else cut}`
- **Auth boundary**: `{where identity is verified and path; else cut}`
````

## Constraints template

Writes `docs/constraints.md`. Create only when real non-obvious invariants, operational limits, or active migration gotchas exist. Cut any empty section; if none has entries, omit the file.

```markdown
# Constraints and gotchas

## Invariants

- `{Non-obvious rule that breaks silently if violated}`: enforced or relied on at `{path}`.

## Operational limits

- `{Limit from config, test, or infra}`: defined at `{path}`.

## Active exceptions

- `{Legacy path or migration rule}`: target is `{new mechanism}`; legacy remains at `{path}`.
```

## ADR template

Writes `docs/decisions/ADR-NNNN-<slug>.md`.

```markdown
# ADR-{NNNN}: {title}

Date: {YYYY-MM-DD} | Status: proposed | accepted | deprecated | superseded by [ADR-MMMM](ADR-MMMM-slug.md)

## Context

{The problem, constraint, and forces before the choice.}

## Decision

{One short paragraph stating the decision and pointing to the affected code path if present.}

## Consequences

- **Gains**: {concrete benefit}
- **Costs**: {concrete trade-off}

## Alternatives considered

- `{alternative}`: rejected because `{reason}`.
```
