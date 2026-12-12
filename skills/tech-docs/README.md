# tech-docs

Writes and trims clean technical documentation ("clean docs") under `docs/`, documenting only what is necessary while keeping the codebase as the single source of truth (SSOT).

Works for services, CLIs, libraries, workers, and monorepos.

## Philosophy

Documentation that restates code, endpoints, schemas, file trees, or test-covered behavior creates two sources of truth (2 SOT) and misleads AI agents when code drifts. `tech-docs` keeps `docs/` small and durable:

- **Code is the SSOT** for implementation, types, endpoints, configs, manifests, and behavior.
- **`docs/` holds only what code cannot express**: system context and external boundaries, architectural decisions (ADRs and why), non-obvious constraints or gotchas, and pointers to the code paths that own each detail.

## Modes

| Mode | When |
| ---- | ---- |
| `audit` | Existing docs overlap with code; flags redundant docs, hack excuses, and enforcement candidates, and asks before removing or trimming them |
| `init` | No `docs/` exists; surveys the codebase and creates only the earned SSOT files |
| `update` | Syncs existing `docs/` after architectural or boundary changes |
| `adr` | Records one architecture decision under `docs/decisions/` |

When `docs/` already exists, the skill checks whether the codebase is already the SSOT for any existing technical docs. If it finds redundant docs, it lists the exact code paths that own that truth and asks the user to confirm cleanup through the harness question tool before deleting or trimming anything.

## Output

```text
docs/
  README.md               # Index + SSOT boundary note + Updated on date
  architecture.md         # System context, external boundaries, state, pointers to code
  constraints.md          # Optional: non-obvious invariants, limits, migration gotchas
  decisions/              # Optional: ADRs (the why behind choices)
    ADR-0001-<slug>.md
```

## Files

- [`SKILL.md`](SKILL.md): SSOT rule, workflow steps, and boundaries
- [`references/ssot-audit.md`](references/ssot-audit.md): classification rules for existing docs and user confirmation flow
- [`references/templates.md`](references/templates.md): lean templates and document rules

Delegates prose writing and anti-AI-slop rules to [`tech-writing`](../tech-writing/README.md) when installed, or instructs the agent to use ASD-STE100 (Simplified Technical English) when `tech-writing` is absent.
