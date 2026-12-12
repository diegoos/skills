# Hunter — Correctness

Hunt logical errors, edge cases, and type issues.

## Hunt for

- Off-by-one errors, null/undefined access, race conditions, state inconsistencies, or non-atomic partial updates that can leave state half-applied on failure
- Unhandled error cases, missing return statements, swallowed errors
- Error contracts: wrong status, empty catch, or success path when the operation failed
- Idempotency gaps on retries for side-effecting operations that claim to be safe to retry
- Incorrect logic (wrong operator, inverted condition, missing edge case)
- Type mismatches or unsafe coercions
- Spec mismatch: does the code match the stated behavior? Are error flows handled?
- Missing tests for a behavior change in this diff (trivial getter/reexport earns none). Use Phase 1 `Tests observed`. Quality does not emit this.
- Feature-gate leaks: feature-flagged or internal-only behavior reachable when the gate is off
- DevEx breakage: changes that break local build or run workflows (new or renamed required env vars without defaults or template updates, remapped ports, or undocumented mandatory setup steps)

## Pass A

Confirm the framework's real return shape (throw vs `{ data, error }`) before asserting a break. Note `regression_risk` for callers and error contracts. Suggested fix preserves error paths.
