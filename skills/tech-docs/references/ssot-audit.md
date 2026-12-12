# SSOT audit and cleanup

Reference for Step 2 of [`SKILL.md`](../SKILL.md). Read whenever existing technical documentation is found in the workspace.

## Classification rules

Inspect each technical document and its sections against the current codebase. Assign one verdict per file or section:

| Verdict | Condition | Action |
| --- | --- | --- |
| **Keep** | Holds context, external boundaries, rationale (ADRs), or non-obvious constraints and gotchas that no code, schema, config, or test expresses. | Leave intact; update broken pointers only if confirmed. |
| **Trim to pointer** | Mixes non-code rationale or boundaries with code inventories (endpoints, file trees, manifest copies, class lists, duplicated behavior). | Keep only the non-code truth and replace the duplicated section with a direct link to the source file that owns it. |
| **Remove** | Restates what code, OpenAPI/GraphQL/Protobuf schemas, database migrations, manifests, CLI `--help`, or tests already define as SSOT, or describes deleted components. | Propose deleting the file so only one source of truth remains. |

### Complementary code recommendations

Do not edit application code, types, linters, or CI during a doc audit. When a doc holds either of the items below, list it in a separate recommendations note instead of keeping it as permanent prose in `docs/`:

- **Recommend enforcement**: a mechanically checkable rule (style, forbidden import, module boundary, or testable invariant) that no type, linter, or test enforces yet. Recommend moving it into a type, lint rule (naming the fix), or test in a separate code task, then deleting the prose.
- **Excuse (hack normalization)**: text that justifies a hacky implementation or workaround with no migration target. Recommend fixing the root cause (or filing an issue) instead of canonizing the workaround in `docs/`; reserve `Active exceptions` in `docs/constraints.md` for active migrations with a named target mechanism.

### Common 2 SOT signals

Flag a doc or section as **Remove** or **Trim to pointer** when it duplicates:

- Directory or file trees.
- Stack, dependencies, or scripts already declared in `package.json`, `go.mod`, `Cargo.toml`, `pyproject.toml`, or `Makefile`.
- Endpoint tables, request or response payloads, or schemas defined in router code, types, OpenAPI, GraphQL, or Protobuf.
- Coding patterns or style examples already visible in source files or enforced by linters.
- Behavioral specs (`Given/When/Then` or `SHALL` lists) that restate implemented and tested code.
- Stale architecture notes that contradict the current tree.
- Duplicate paraphrases of the same non-code fact across multiple docs (keep one home heading and link to it with at most a one-line gloss).
- Unchecked code snippets copied from source that can drift on renames (replace with a pointer to the real source or test file).
- Catch-all files with vague names (`docs/notes.md`, `docs/misc.md`, `docs/guide.md`) that force an agent to open the file to see whether it applies.
- Generic prose that fails the portability test (sentences that could move unchanged to another repository) or vague adjective directives with no evidence.

Default for ADRs: **Keep** historical ADRs; when code contradicts an active ADR, propose marking it `superseded` or `deprecated` instead of deleting history.

## User confirmation flow

1. Present a concise audit table in chat before asking:
   - File or section path
   - Verdict (`Remove` or `Trim to pointer`)
   - Code SSOT path (the exact file or directory that already holds that truth)
   - One summary line with the estimated reduction (files removed or trimmed and lines cut), plus any separate **Recommend enforcement** or **Excuse** items when found.
2. Call the harness's structured question tool (for example `ask_question`, `AskUserQuestion`, or the equivalent tool in the current harness) with clear options:
   - Clean up all flagged docs (remove redundant files and trim mixed files to code pointers)
   - Trim only (keep all files, replace duplicated sections with pointers to code)
   - Keep existing docs unchanged (skip cleanup)
   - Select specific files to clean up
3. If the harness provides no structured question tool, present the same options directly in chat and wait for the user's reply.
4. If the run is non-interactive and cannot ask, stop, report the flagged files as blocked, and leave existing files unchanged.

## Completion criterion

Every existing technical doc has a verdict backed by a real code path when flagged, and any mechanically enforceable rules or hack excuses are listed separately as code recommendations. When any item is `Remove` or `Trim to pointer`, the user has received the evidence table with the estimated reduction and explicitly confirmed the cleanup option before any deletion or trim runs, or a non-interactive run stopped as blocked.
