# Skills

Personal collection of AI agent skills in Markdown. Each skill is the procedure an agent follows for one job, such as code review, docs, commits, or security.

Notable changes live in [CHANGELOG.md](CHANGELOG.md).

## Available skills

| Skill                                                        | What it does                                                                                                                   |
| ------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ |
| [write-great-instructions](skills/write-great-instructions/) | Writes the files an agent reads, such as `AGENTS.md`, `CLAUDE.md`, Cursor rules, and Copilot instructions.                     |
| [code-review](skills/code-review/)                           | Reviews a pull request, diff, commit, or files in one fast read-only pass for bugs, security issues, and code quality.         |
| [code-review-plus](skills/code-review-plus/)                 | Reviews a pull request or diff for bugs, security issues, and code quality, and can apply the fixes you pick.                  |
| [coding](skills/coding/)                                     | Writes, fixes, simplifies, and speeds up code with the least new code, reusing what the project already has.                   |
| [human-writing](skills/human-writing/)                       | Writes, rewrites, or audits prose so it sounds human, without AI writing patterns in English or Brazilian Portuguese.          |
| [make-changelog](skills/make-changelog/)                     | Keeps a changelog: creates it, records notable changes, and bumps the version only when you ask.                               |
| [make-commits](skills/make-commits/)                         | Writes a commit from the git diff in the project's style, one commit per reason, or only the message when that is all you ask. |
| [make-skill](skills/make-skill/)                             | Writes or edits an AI agent skill so the agent follows the same process on every run.                                          |
| [makefile-expert](skills/makefile-expert/)                   | Writes or reviews a GNU Make Makefile.                                                                                         |
| [markdown-writer](skills/markdown-writer/)                   | Writes Markdown that people can scan and an agent can parse.                                                                   |
| [plan-interview](skills/plan-interview/)                     | Interviews you in structured rounds to clarify intent, scope, and decisions before finalizing an implementation plan.          |
| [sass-with-bem](skills/sass-with-bem/)                       | Writes Sass/SCSS so each component rule compiles to one BEM class.                                                             |
| [tech-docs](skills/tech-docs/)                               | Writes minimal technical docs and ADRs without duplicating the code, and confirms cleanup of redundant docs.                   |
| [tech-writing](skills/tech-writing/)                         | Writes, rewrites, or reviews technical prose in a direct, controlled style in English or Brazilian Portuguese.                 |

The agent follows each skill's `SKILL.md`. Some skills also include a `README.md` for people, a `PATTERNS.md`, or templates under `references/`.

<details>
<summary>Deprecated</summary>

Archived under `deprecated/`. A normal `npx skills add` does not install these.

| Skill                                                    | What it does                                                                                               |
| -------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| [deep-security-review](deprecated/deep-security-review/) | Archived. It used to review a change for security issues, build a threat model, and rate what it finds.    |
| [frontend-design-plus](deprecated/frontend-design-plus/) | Archived. It used to build or restyle a web page, screen, or component.                                    |
| [make-docs](deprecated/make-docs/)                       | Archived. Replaced by [`tech-docs`](skills/tech-docs/). It used to write architecture docs and specs.      |

Archived OpenCode agents (`ask`, `reviewer`) live in [deprecated/opencode-agents/](deprecated/opencode-agents/).

</details>

## Quickstart

Install with the [skills.sh](https://www.skills.sh/) CLI:

```bash
# all skills under skills/
npx skills add diegoos/skills

# one skill
npx skills add diegoos/skills --skill coding
```

After install, call them from the harness with a slash command or with natural language, depending on the skill.

## How to use

Some skills start from what you ask:

```text
"Write an AGENTS.md for this project"            → write-great-instructions
"Tighten this CLAUDE.md"                         → write-great-instructions
"Write Cursor rules for our TSX components"      → write-great-instructions
"Add an endpoint that lists orders"              → coding
"This function is too nested"                    → coding
"This loop is doing N+1 queries"                 → coding (named hotspot)
"Start a changelog for this project"             → make-changelog (init)
"Record these changes in the changelog"          → make-changelog (update)
"Bump the version"                               → make-changelog (bump)
"Generate technical docs for this codebase"      → tech-docs (init)
"Audit existing docs for overlap with code"      → tech-docs (audit)
"Update the technical docs after these changes"  → tech-docs (update)
"Record the decision to use Postgres"            → tech-docs (adr)
"Create a skill for reviewing SQL migrations"    → make-skill
"Tighten the description and steps in this skill" → make-skill
"Write a commit message for these changes"       → make-commits (draft)
"Commit these changes"                           → make-commits (commit)
"Amend the commit you just made"                 → make-commits (amend)
"Add a BEM card component in SCSS"               → sass-with-bem
"Fix the formatting in this README"              → markdown-writer
"Add a Makefile for docker and lint"             → makefile-expert (write, glue)
"Review this Makefile for make -j"               → makefile-expert (review, compile)
"Rewrite this runbook to be clearer and direct"  → tech-writing
"Review this README for plain technical prose"   → tech-writing
"Write an email announcing this launch"          → human-writing (write)
"Make this post sound more human and direct"     → human-writing (rewrite)
"Check this draft for AI slop"                   → human-writing (detect)
```

User-invoked only (`disable-model-invocation`). Call by name:

```text
/code-review                   → fast single-pass review (uncommitted changes, or current branch vs base)
/code-review <PR|commit|branch>→ fast single-pass review of a PR, commit, branch, or file path
/code-review-plus              → PR/diff review (Correctness, Security, Quality by default)
/code-review-plus quality      → Quality hunter only (also: correctness, security, architecture, performance)
/code-review-plus fix          → P0, P1, and vuln from the last report; leftover IDs printed (aliases: apply, implement)
/code-review-plus fix all      → every P0–P3 finding
/code-review-plus fix 2,3,6    → those Findings IDs
/code-review-plus prune        → drop old docs/code-review review files (count first, then choose)
/code-review-plus help         → explain how the skill works
/plan-interview                → clarify a vague request, resolve open decisions, and align scope before writing a plan
```

See [`code-review` vs `code-review-plus`](skills/code-review/README.md#code-review-vs-code-review-plus) to pick between the two review skills.

Harnesses also accept forms like `/tech-docs audit`.

## Agent rules

[global-rules.md](global-rules.md) is a short defaults file the agent always loads: direct replies, the same model for subagents, prose kept on one line, a preference for `rg` and `fd`, a stop when blocked, limits on git, secrets, and production, conventional commits, and candid output in STE100 style.

The same rules can live in `~/.codex/AGENTS.md` for Codex, `~/.claude/CLAUDE.md` for Claude, `~/.config/opencode/AGENTS.md` for OpenCode, or `~/.cursor/rules/agent-rules.md` for Cursor.
