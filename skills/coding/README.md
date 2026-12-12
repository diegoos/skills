# Coding

Makes the code change you ask for with as little new code as possible. It uses what your project already has, adds nothing you did not ask for, and still updates every place the change touches.

Use it for any code edit: a new feature, a bug fix, a refactor, or a slow path. It does not write docs, agent instructions, skills, Makefiles, or CSS-only restyles, and it reviews code only when you ask for an edit.

## How it works

1. It reads the code the change touches and lists what the change must reach: callers, tests, fixtures, config, and exports.
2. It takes the first option that works: skip it, reuse code from the project, use the standard library or an installed dependency, write one clear line, or write the minimum new code. When existing code already does the job, it says so and edits nothing.
3. A bug fix goes to the root cause, so a guard that only hides the symptom does not count. A speed request starts from the slow spot you name or one it finds, such as an N+1 query.
4. New logic with a branch, a loop, a parser, money, or security gets one small test, keeping decision logic separate from I/O when that avoids mocks, and runs it when the environment allows. A trivial change gets none. Your project's rules decide when its full test suite and linter run, and [`code-review-plus`](../code-review-plus/README.md) runs them on a fix.
5. The reply ends with what it skipped and any risk you should know.

## Code rules

- KISS, DRY, and YAGNI: the simplest path with private module internals, one place for each decision and piece of state (deriving lists and maps from one source of truth instead of hand-syncing copies), and nothing built for later, such as an interface with one implementation, a wrapper that only passes calls through, or an option nobody uses.
- New or rewritten functions stay at a cyclomatic complexity of 13 or less, unless your project sets its own limit, and nesting of 3 or more or an unclear happy path still triggers simplification.
- The code follows the naming, errors, imports, and structure of the code around it.
- Put facts in a name, type, or module boundary first; comments explain only the local why that the code cannot enforce or show, touched code drops tautological, stale, and hack-excuse comments, and cross-cutting decisions belong in an ADR.
- A blank line goes before an `if` or loop that follows a declaration, before a `return` or `throw` that follows another statement, and after a closed block. This holds even when the rest of the file skips it, unless a configured formatter rewrites spacing.
- The first version is already cheap: no query or file read inside a loop, and a cache or index waits for a measured slow spot.
- It never cuts input validation, error handling that prevents data loss, security, accessibility, or anything you asked for, and it never silences the compiler or linter.

A shortcut with a known limit gets a `ceiling: <limit>; upgrade: <path>` comment in the code, and the reply repeats it.

## Files

- `SKILL.md`: the procedure.
- `agents/openai.yaml`: the picker name and invocation setting.
- `README.md`: this file.

## Related

[`code-review`](../code-review/README.md) and [`code-review-plus`](../code-review-plus/README.md) read this skill when it is installed (for their Quality Floor, and in `code-review-plus`'s fix branch). Without it, they use their own default rules, and the report says so.

## Install

```bash
npx skills add diegoos/skills --skill coding
```

Then ask in plain language, for example "Add an endpoint that lists orders". The [root README](../../README.md) has more examples.
