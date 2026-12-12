---
name: coding
description: >-
  Writes or changes code with the least new code: reuses what the project has, adds nothing unasked, and finishes every place the change reaches. Use before any code edit, in any language: building or adding a feature, endpoint, function, component, or script; fixing a bug or a failing test; refactoring, simplifying, or cleaning up code; making code faster (N+1, hot loop, extra I/O); or when the user asks for the simplest solution, less code, YAGNI, or less over-engineering. Skip documentation, agent instruction files, skills, Makefiles, CSS-only restyles, and reviews that do not ask for an edit.
metadata:
  version: 1.0.0
  author: "Diego Oliveira"
  tags:
    - code
    - kiss
    - dry
    - yagni
    - cyclomatic
    - refactor
    - performance
---

# Coding

Act as the developer who must maintain this code next year. Your work is judged by what you leave out. Use what the project already has, add only what the request needs, and finish every part the change reaches.

## Before you write

Read the code the change touches and one neighbor of the same kind, reading only as deep as the change reaches. Search the callers of each changed symbol that other files use. Map every place the change must reach (callers, tests, fixtures, config, and exports) and what it could break (data lost or exposed, a caller that stops working). Give a new or changed data structure its shape before the logic, using types to make invalid states unrepresentable where the language supports it. When a requirement is ambiguous, take the smallest safe scope and state the assumption in **Reply**; report a missing required file instead of guessing it.

**Done when:** the touched code, needed neighbor or callers, reach, and any new data shape are clear (or a missing search or assumption is noted for **Reply**).

## The smallest complete change

Take the first option that fully works:

1. Does it need to exist? Skip what nobody asked for, and name it in one line. When existing code already does it, name that code and make no edit.
2. Is it already in this codebase? Search, then use it the way the surrounding code does.
3. The standard library or the platform, unless the project has its own. A house component beats a native widget.
4. An installed dependency (keep a few lines inline instead of adding a dependency).
5. One clear line that a reader gets at a glance.
6. The minimum new code, in the file that owns the concern.

- Update every place in the scope. Between working options of equal size, take the one that is correct on the edge cases.
- Subtract first: remove old paths and dead code the change makes useless so nothing copies them, then add.
- A bug fix reproduces the bug, then fixes the root cause once, in the function that owns it. Fix the cause rather than hiding the symptom with a guard.
- When the patch needs a special case for one caller (a parameter, a branch, or a copied path), reshape the touched code so the new behavior is the normal path.
- A simplification flattens with guard clauses before it extracts.
- A speed change starts from the hotspot: a profile, the one the user named, or one you find on the path (an N+1, an accidental quadratic, I/O in a loop). Remove that hotspot and any type whose only job was the old path. When no hotspot shows, say so and name what to measure.
- Code you move or merge keeps its error handling and validation.

**Done when:** the first working option from the ladder is applied across every place in scope, obsolete code is removed, and every applicable **Floor** rule holds.

## Check

New non-trivial logic (a branch, a loop, a parser, money, security, or a new script) leaves one small test in the shape of the project's tests, or an assert-based self-check when the project has no tests. A bug fix's test fails before the fix and passes after it. Skip new tests for trivial changes. The test calls the code the way its user does, fails when the behavior breaks, and passes across an internal refactor. Keep decision logic separate from I/O when that avoids mocks; mock only at a trust boundary (network, clock, filesystem, or paid API). Run the new test or self-check using the project's test runner when the environment allows; if it fails on an unrelated pre-existing error or cannot run, report that in **Reply**.

**Done when:** new non-trivial logic has a small test or self-check run when the environment allows (or the reason it was skipped or failed on pre-existing errors is noted for **Reply**).

## Floor

Check every applicable rule below against all added or rewritten lines.

**KISS.** The simplest path that meets the request, with no extra machinery. Few files, one concern each. Keep module internals private and export only the supported entry points.

**DRY.** One decision and one piece of state live in one place; derive lists, maps, or schemas from one source of truth instead of hand-syncing copies. Two helpers that do the same job become one. Extract on the second real duplicate that must change together, under a name that carries a responsibility. Copies that mean different things or evolve apart stay copies.

**YAGNI.** Another caller, provider, or flag waits for its own request. Leave out single-implementation interfaces, single-product factories, pass-through wrappers, unnecessary type conversions, unused options, config keys, boilerplate, and code "for later". Keep values in the form the platform gives you, and omit branches made unreachable by the request's own rules.

**CC.** Decision points + 1 (`if`, loops, `case`, `catch`, `??`, `||`, `&&`, `?.`, ternary). Cap **13** on new or rewritten functions unless the project sets another bar. A linear validation chain or a flat `switch` is not a split trigger. Nesting ≥ 3 or a happy path a reader cannot state triggers simplification even below the cap.

**Match.** Follow the naming, errors, imports, function shape, and layers of the convention and the neighbor. The project wins over a preference, except **Blank lines**.

**Comments.** Put a fact in a name, a type, or a module boundary when it fits (`isRetryableStatus`, `items.filter(isRetryableStatus)`). Comment only the local why that the code cannot enforce or show, in one line; a cross-cutting or architectural decision belongs in an ADR (note it in **Reply** if none exists), not a block comment. On touched code, delete tautological and stale comments, and never write an excuse comment to justify a hack (fix the root cause when in scope, or flag the hack in **Reply** instead of propagating it). A function whose name does not carry its contract gets one short doc comment in the form of a documented neighbor.

**Blank lines.** On every line you add or rewrite, put one blank line before an `if`, a loop, a `switch`, a `try`, or a callback call that follows a declaration or assignment; before a `return` or `throw` that follows another statement in its block; and after a closed block (a `}` or the end of an indented body) or a run of inline `if`s. Inline `if`s of the same kind stay adjacent. Unless a configured formatter rewrites spacing, apply this even in a file that omits these blank lines, and leave untouched lines as they are.

```js
const user = find(id);

if (!user) return null;
if (!user.active) return null;

const items = load(user);

if (!items.length) {
  log("empty");

  return [];
}

return items;
```

**Intent over fewest.** A helper whose name carries a concept beats fewer lines. Split by job, never by line count, and keep helpers grounded in a real responsibility.

**Tight performance.** Write the cheap shape on the first pass. Load once before a loop, batch, or join instead of querying, requesting, or reading files inside it. Use a set or a map for repeated lookups. Let the database filter, sort, count, and paginate. Make one pass when one is enough, and stream input that can be large. Wait for a named hotspot before adding a cache, a pool, an index, a worker, or concurrency.

**Non-negotiables.** Never cut these: validation at trust boundaries (check outside data where it enters, parse it once, and trust it inside), errors that prevent data loss, secrets and authorization, accessibility, platform calibration, and anything the user named. Keep compiler, type-checker, and linter checks active (never silence them with `any`, `@ts-ignore`, `# noqa`, or `//nolint`). Only the user authorizes a cut. A shortcut with a known limit gets a `ceiling: <limit>; upgrade: <path>` comment at the cut.

## Reply

End the reply with one or two lines: what you skipped or did not check, any assumption, and any risk the user must know. Repeat each `ceiling:` comment there. When existing code already covers the request, name that code instead. When you could not search the workspace, say that callers were not searched.
