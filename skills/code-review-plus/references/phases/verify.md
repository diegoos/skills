# Phase 2.5 — Verify

Reject false positives after all pipelines return. Only candidates that survive Pass B enter synthesis.

When keep/drop is unclear, read `./references/examples/kept-vs-dropped.md`. Check every Security candidate against § Security precedents in that file (default verdicts). When a candidate is about branching, nesting, a complexity score, speculative abstraction, or YAGNI, also read `./references/complexity.md`.

## Intake

Confirm each candidate still carries:

- `evidence_level: proven | likely`
- `exploit_or_break_path` with a pointable line today (break, exploit, or cost)
- `suggested_fix` that is minimal and local when possible

Fill a missing field from the re-read. Drop immediately when no pointable line exists today, the path is speculative, or `location` is on Phase 1 `Skip` and that path's behavior did not change.

## Pass B

Re-open `file:line` plus callers, middleware, shared helpers, and consumers as needed. Three questions on **every** remaining candidate:

1. Does the break, exploit, or today's cost hold on reading the code, with a pointable `file:line`? For Security: at the lowest privilege that reaches it, with no existing control at a cited line that blocks it.
2. Does this contradict another candidate?
3. Would the suggested fix pass the **regression gate** (minimal, local, respects what-must-not-change), and does `regression_risk` name what it can break?

Drop or downgrade any item that fails. When two candidates contradict, keep the one the re-read code supports and drop the other with that reason. Future-only risks become hardening, not blockers. Keep maintainability when today's cost is pointable, including Quality extras the Floor did not name. Keep a real issue when `pipeline` is a mismatch; synthesize assigns category. Dead-code after a full consumer search goes to Dead Code, not P0. Formatter/linter style stays unflagged unless the line is broken or unsafe today. Never report unfinished research (for example, "if the backend or caller handles this, it is fine") when that code is in the repo — read it and either confirm or drop. Drop intentional breaking changes or safeguard/flag removals explicitly covered by `Intent` and well-constrained in scope; still keep when downstream impact is unaddressed, scope leaks, or the change looks unsafe or malicious.

`likely` with a pointable line: re-read. Confirm → **proven**. Line holds but the path is still incomplete → keep as hardening (not P0/P1). No line today → drop.

On residual ambiguity (middleware vs route, framework return shape, a break only runtime can prove): downgrade or mark unverified. Pass B decides on this candidate set.

### P0 bar

P0 is an exploit/break path reconfirmed today with a pointable `file:line` after Pass B. Maintainability, YAGNI-without-a-hole, verified unused code, and a break only runtime can prove stay below P0 (unverified or hardening). P0 and P1 require `evidence_level: proven`.

## Verification artifact (required per candidate)

```yaml
status: kept | dropped | downgraded
drop_reason: # required when dropped or downgraded
verification_note: # files and callers/middleware re-read, then why it survived or failed
# keep original CandidateFinding fields when kept/downgraded
```

Pass B is complete only when `verification_note` cites what was re-read (`file` plus callers / middleware / helpers as needed). A note with no citation is not Pass B.

**Report bar:** only `kept` and `downgraded` enter Phase 3. Phase 3 assigns severity; those findings (with adjusted severity) enter the report. Record verified vs dropped/downgraded counts for the summary. Copy `quality_source` from the Quality hunter when Quality ran.

## Post-report calibration (optional)

If the user asks to calibrate this review, follow `./references/examples/eval-notes.md` in the conversation (write a file in the reviewed repo only if they ask).

## Completion criterion

Every candidate has `status` and a `verification_note` that cites the files/callers re-read. Dropped/downgraded counts are recorded for the summary. P0 candidates that fail the P0 bar are downgraded or marked unverified. `quality_source` is available for persist when Quality ran.
