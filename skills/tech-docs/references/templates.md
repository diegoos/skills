# Templates and writing rules

Reference for Step 4 of [`SKILL.md`](../SKILL.md). Read before writing any file under `docs/`.

## Contents

- [Writing rules](#writing-rules)
- [Index template](#index-template)
- [Architecture template](#architecture-template)
- [Constraints template](#constraints-template)
- [ADR template](#adr-template)

## Writing rules

- **One language**: use the locked language across headings, prose, and table text; keep identifiers, file paths, commands, flags, and code fences in source form.
- **Portability test**: cut any sentence that could move unchanged to another repository, or replace it with a concrete mechanism or path from this repo.
- **Evidence bar**: include numbers (limits, timeouts, budgets) only when a config, test, or comment in the repo states them.
- **Pointers over copies**: link directly to the file or directory that owns the implementation detail instead of summarizing its contents.
- **Clean structure**: keep one topic per heading, put commands in backticks, stop heading depth at `h3`, and keep skill meta-commentary out of `docs/`.
- **No AI slop**: write direct, active-voice prose and run a literal scan before finishing. Never use em dashes (`—`), en dashes (`–`), or ` -- ` in prose (use a period, comma, colon, or parentheses; keep dashes only in code, commands, paths, and URLs). Cut AI filler, inflated adjectives, and literal calques (such as `prontidão` / abstract `readiness`, `robusto` / `robust`, `crucial`, `orquestrar`, `alavancar` / `leverage`, `endereçar`, `holístico`, `sem fricção` / `seamless`, `abrangente` / `comprehensive`, `cenário` / `landscape`, `mitigar` when `reduzir`/`evitar` fits). Cut `Not X but Y` contrasts, trailing gerund/`-ing` clauses (`..., garantindo X`, `..., ensuring X`), one-line summary closers, forced triads, empty lead-ins (`Abaixo estão...`, `Below are...`), and decorative bold list labels.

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
