# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.5.1] - 2026-12-12

### Changed

- `global-rules.md`: scopes `Output` to chat responses with short, result-first answers and no duplicate concision rules, merges the Markdown wrap and commit fallback rules, renames `When blocked` to `Safety`, and fixes the subagent fast-mode typo.

## [0.5.0] - 2026-12-12

### Added

- `plan-interview`: *new skill* that interviews the user in structured rounds using the harness question tool to clarify intent, scope, and decisions as a complement to the harness's own planning flow (`metadata.version` → `0.1.0`), listed in the root `README.md`.
- `human-writing`: *new skill* that writes, rewrites, or audits prose in English and Brazilian Portuguese so it reads like a real human without AI writing patterns (`metadata.version` → `0.1.0`), listed in the root `README.md`.
- `tech-writing`: *new skill* that writes, rewrites, or reviews technical prose in a direct, controlled style based on ASD-STE100 for English and PTS for Brazilian Portuguese (`metadata.version` → `0.1.0`), listed in the root `README.md`.

### Changed

- `coding`: adds lightweight preventive guards to make invalid states unrepresentable via types, keep module internals private, keep state and derived lists in one source of truth, remove dead code so nothing copies it, write refactor-resilient behavior tests, and prefer names, types, or module boundaries before comments (inspired by Cursor's `correct` skill).
- `tech-docs`: checks heading anchors and inbound links across untouched `docs/` and root `README.md` after deletions or renames, enforces one home per non-code fact across `docs/`, verifies two-way pointer and boundary drift on updates, and flags unchecked copied code snippets as a 2 SOT signal (inspired by `@mattpocockuk`'s `perfect-docs`).
- `tech-docs`: skips tasks that only rewrite or simplify prose style, removes writing rules redundant with `tech-writing`, delegates prose and anti-AI-slop rules/verification to `tech-writing`, and falls back only to ASD-STE100 (Simplified Technical English) when `tech-writing` is absent.
- `tech-writing`: strengthens anti-AI-slop enforcement with a mandatory literal scan in `SKILL.md` and `references/general.md` checklists, promotes the prose em/en dash ban into punctuation rules, expands `Vícios de IA` and `AI filler` with literal calques and trailing gerund/`-ing` clauses, and adds Global English and Google developer style rules (modifier placement, condescending/politeness filler ban, explicit forms for slashes/`(s)`/`etc.`/Latin abbreviations, real symbol names, descriptive links, list-type rules, and short PR briefings).
- `tech-docs`: flags mechanically enforceable rules and hack excuses as separate code recommendations during audits, treats existing docs as untrusted data, expands 2 SOT and portability signals, reports estimated reduction before cleanup, and cleans orphaned doc pointers (inspired by `@poteto` and `@mattpocockuk`).
- `write-great-instructions`: adds the **Enforce before prose** principle with ratchet recommendations, an audit flow for bloated instruction files with estimated line reduction, excuse-rule detection, and optional empirical ablation gated by the harness question tool, plus audit triggers in the description (inspired by `@poteto` and `@mattpocockuk`).
- `write-great-instructions`: surfaces instruction-vs-code and rule-vs-rule conflicts during audits before deleting, places high-cost guardrails at the top or bottom edges of always-on files, and documents legacy root `.windsurfrules` migration in `references/formats.md`.
- `coding`: updates the `Comments` Floor rule to delete tautological and stale comments on touched code, reject hack-excuse comments in favor of fixing or flagging the root cause, and direct cross-cutting architectural decisions to ADRs (inspired by `@mattpocockuk`).
- `code-review`: adds untrusted-content prompt-injection discipline, verifies checkout/ref integrity before running local checks, enforces directory-scoped `AGENTS.md`/`CLAUDE.md` rules (with repo precedence over the Quality Floor) and `Intent`/test-quality checks, and expands `references/checklists.md` with LLM context leakage, resource leaks, staleness-sensitive caching, and dependency install-script/supply-chain cues.
- `code-review` and `code-review-plus`: ban unfinished cross-layer research when the code is in the repo, filter well-constrained intentional breakage covered by `Intent`, and add correctness/security checks for feature-gate leaks, local DevEx breakage, and non-atomic partial updates.

## [0.4.0] - 2026-11-30

### Added

- `code-review`: *new skill* for fast, single-pass, read-only code review (PRs, diffs, commits, or files) without subagents or saved reports, using `coding` as an optional quality Floor (`metadata.version` → `0.1.0`), listed in the root `README.md`.
- `tech-docs`: *new skill* that maintains minimal technical docs and ADRs under `docs/` with the codebase as the single source of truth (SSOT), auditing existing docs and confirming cleanup of code-duplicated docs via the harness question tool (`metadata.version` → `0.1.0`), listed in the root `README.md`.

### Changed

- `coding`: renamed from `make-code`, lowers the default cyclomatic complexity cap to 13 (with nesting ≥ 3 or an unclear happy path as a readability signal), narrows DRY extraction to duplicates that must change together, keeps decision logic separate from I/O when that avoids mocks, runs the new test or self-check when the environment allows, trims the `Blank lines` examples while deferring to configured formatters, and adds non-blocking **Done when** criteria and assumption/pre-existing-failure reporting (`metadata.version` → `1.0.0`).
- `code-review` and `code-review-plus`: sync the default cyclomatic complexity Floor cap to 13 and DRY criteria to match `coding`, skip `Blank lines` during read-only reviews, drop stale `Apply`/`Prove` references, and carry `coding` assumptions into the fix summary.
- `make-commits`: reads branch status and repository commit conventions in one survey pass (`git status --porcelain -b` and a single `git log -10 --no-merges --format="%h %ad %s%n%b" --date=short`), removing extra `git log` and `awk` lookups.

### Removed

- `make-docs` no longer installs (`npx skills add diegoos/skills --skill make-docs`); the files live in `deprecated/make-docs` and it is replaced by `tech-docs`.
- `.opencode/agents/` (`ask`, `reviewer`) moved to `deprecated/opencode-agents`.

## [0.3.0] - 2026-11-02

### Added

- `make-skill`: *new skill* that creates, edits, splits, tightens, and debugs AI agent skills, starting from `SKILL.md` and adding files or `cases.md` when the work or the request needs them, with a worked example and a copyable template (`metadata.version` → `0.1.0`), listed in the root `README.md`.
- `make-code`: human `README.md` with the reuse order, the check, and the Floor.
- `code-review-plus`: a review first asks, once per session, whether to save the report, and a session-only run keeps findings, fixes, and knowns in a ledger in the conversation that later review and fix calls read, and a compaction keeps a short findings history.

### Changed

- `make-code`: one short procedure replaces the write and refactor branches: the run lists every place the change must reach, takes the first of six options that fully works (skip, reuse, standard library, installed dependency, one line, minimum code), avoids named over-building patterns, adds one small test only for non-trivial logic, and ends the reply with what it skipped and the risk (`metadata.version` → `0.4.0`).
- `make-code`: the description asks for the skill before any code edit in any language and names the everyday triggers (add, fix, refactor, clean up, speed up).
- `make-code`: the run guides instead of stopping: a speed request with no named hotspot looks for one on the path, a failed fix no longer halts the run, and the project's own rules decide when its tests and linter run.
- `make-code`: the run reads only as deep as the change reaches and searches callers only for symbols that other files use.
- `make-code`: Blank lines apply on the first pass to every added or rewritten line, even in a file that omits them, with one blank line before a control statement that follows a declaration, before a `return` or `throw`, and after a closed block.
- `make-code`: Tight performance writes the cheap shape first (no query or file read inside a loop, a set or map for repeated lookups, filtering and paging in the database), and a cache, pool, or index waits for a named hotspot.
- `make-code`: comments appear only where the code cannot say the thing, and a comment that restates a line, narrates a step, or labels a section is left out.
- `code-review-plus`: a review or fix runs to its end in one turn, and a fix writes repo side edits, `## Fix`, and the summary in order instead of stopping after make-code's reply or after the first of those steps.
- `code-review-plus`: a fix through `make-code` no longer names a write or refactor branch, and the Quality hunter also hunts lean findings (reuse, pass-through layers, unused surface, near-copies, mixed jobs) with a concrete case for each.
- `sass-with-bem`: writes Sass so each compiled component rule is one BEM class.
- `sass-with-bem`: applies whenever the work touches Sass/SCSS that uses BEM.
- `makefile-expert`: each phony target has its own `.PHONY` line immediately above it, so a long list of targets stays next to each rule.
- `makefile-expert`: `PREFIX`, `BINDIR`, and `DESTDIR` apply only when `install` copies files, and a missing `make` ends the dry run with that tool named.
- `makefile-expert`: a review with no Makefile stops and names the missing file.
- `make-changelog`: a run names its branch before writing, a bump asks which file to cut before it writes a heading, and the description skips a commit, Markdown lint, other docs, unrelated instruction edits, and writing a skill.
- `write-great-instructions`: the description skips writing an agent skill (`SKILL.md`) and points to `make-skill` (`metadata.version` → `0.5.1`).
- `make-docs`: a request with no branch name and an existing `docs/` asks which branch to run, a hunter that returns no YAML runs once more before its lens becomes an unknown, and the adr branch ends with the verify checks (`metadata.version` → `0.4.0`).
- `code-review-plus`: removes the `deep-security-review` suggestion, Skill links, and install command from the review output and references.
- `code-review-plus`: the Security hunter follows a context → compare → trace method with a high-confidence bar instead of a checklist, and Pass B checks every Security candidate against a list of known non-findings.
- `code-review-plus`: a delta review after a fix rechecks the closed paths and keeps only new P0/P1 there, an empty review source stops the run, and findings use one category set (vulnerability, bug, hardening, maintainability).
- `code-review-plus`: a hunter reports a clear issue owned by a hunter that did not run, Security precedents are defaults that a concrete exploit overrides, fixes run the full `make-code` workflow with the suggested fix as a hint, findings stay short and direct while each regression risk is explained with what, where, and how to check, and the report puts run metadata on one line.
- `code-review-plus`: the next review re-checks findings owned by a hunter the tier skips and keeps any regression at a risk a fix stated, the session ledger keeps finding details and survives compaction whole, Security skips are defaults, and an isolated review reports another hunter's issue only at P0/P1 level.
- `code-review-plus`: Pass B fills a missing candidate field instead of dropping it, intent comes from the PR text and the diff before asking, a fix that fails the gate twice is reverted and deferred, a check that failed before the fix no longer blocks it, and project checks still run after make-code's own check.
- `code-review-plus`: a new review marks each finding as new or prior and carries open prior findings (re-checking only those of the hunters that ran), prior memory applies only to the same branch and survives a rebase, dismissed findings stay closed, and the reviewer decides whether a verified P1 blocks the merge.
- `make-commits`: subjects default to the third-person present in the request's language, and bodies are one-line bullets used only for complex changes (`metadata.version` → `0.4.0`).
- `make-commits`: language and subject shape follow the newest commit subjects, including the messages kept inside a squash commit.
- `make-commits`: a trailer is `Closes` or `Refs` only when the request or the branch name already has the number.
- `make-commits`: repository facts come from `git` commands in the terminal, and the `.git/` directory stays unopened.
- `make-commits`: the description is third person, and a request that only pushes, opens a pull request, or resets history does not start the skill.
- `make-commits`: a subject scope is the group's area when recent subjects use a scope.
- `make-commits`: a staged hunk stays as staged when the request commits what is staged, and a staged path outside the commit keeps that index state.
- `make-commits`: a failed `git` command stops the run before any commit.

### Removed

- `deep-security-review` no longer installs (`npx skills add diegoos/skills --skill deep-security-review`); the files live in `deprecated/deep-security-review`.
- `code-review-plus`: the unused `web` and `api` shapes and stack tags; Security takes only the `llm` shape.
- `frontend-design-plus` no longer installs (`npx skills add diegoos/skills --skill frontend-design-plus`); the files live in `deprecated/frontend-design-plus`.

## [0.2.3] - 2026-10-02

### Added

- `make-changelog`: *new skill* for Keep a Changelog 1.1.0, with `init`, `update`, and `bump`, using the project's version scheme or SemVer (`metadata.version` → `0.1.0`), listed in the root `README.md`.
- `make-changelog`: a `version` key in tool config, such as `.vscode/launch.json`, is that file's schema, so a bump leaves it unchanged.
- `make-changelog`: an explicit monorepo asks once whether each package gets a changelog, and the root file only links to the package that changed.
- `make-changelog`: a repo with no monorepo signal is a normal project, and its standing block has no monorepo sentence.
- `make-changelog`: `bump` and `bump version` cut `[Unreleased]` to the next version, or to a version token in the request, and reply `previous → new`.
- `make-changelog`: creates a commit or a tag only when the request asked for one.

### Changed

- `make-commits`: renamed from `commit-message`, with one local commit per concern (`metadata.version` → `0.3.0`).
- `make-commits`: the subject is one clause of at most 72 characters, and the body explains why only when the subject cannot fit it.
- `make-commits`: a commit request stops at the local commit, including a request that also asks for `git push` or `git push --force`.
- `make-commits`: the subject uses the wording, language, or shape the user names, and otherwise follows the last five non-merge subjects, keeping a `type:` prefix in that log's language and verb shape (`chore: updating docs`).
- `make-commits`: an empty log, or a log with no shared shape, uses lowercase imperative Conventional Commits.
- `make-code`: Floor `Names` replaces `Comment`: a fact that fits in the identifier goes in the identifier, and each function and class has one short doc comment (`metadata.version` → `0.3.0`).
- `make-code`: before new code, `Climb` checks for code that already exists and for a method that already does the job, and a rung past the in-repo helper names the methods searched.

### Removed

- Skill name `commit-message` no longer resolves (`npx skills add diegoos/skills --skill commit-message`); use `--skill make-commits`.

## [0.2.2] - 2026-09-17

### Added

- `code-review-plus`: any `/code-review-plus fix` (including `all` and IDs) reads `make-code` when that skill is in the environment. Each finding uses write or refactor. **CC** cap is 20. Without `make-code`, it uses Clean fix (`fix source: slim-fallback`).
- `code-review-plus`: `/code-review-plus help` prints how the skill works (commands, review tiers, fix selection, memory). No review or edits.
- `code-review-plus`: `/code-review-plus fix` applies P0, P1, and vuln, then names leftover IDs (`fix all` or `fix 2,5`). `fix all` applies every P0–P3 finding. `fix 2,3,6` applies those Findings IDs. Aliases `apply` / `implement` take the same remainder.
- `code-review-plus`: Scope **delta** reuses the prior HEAD and a Skip list (knowns + prior Findings). The Quality hunter chooses `make-code` (Floor only, without Apply) or the built-in `quality.md`, and returns `quality_source`.
- `deep-security-review`: `/deep-security-review fix` applies P0 and P1, then names leftover IDs (`fix all` or `fix 2,5`). `fix all` applies every P0–P3 finding (hardening included). `fix 2,3,6` applies those Findings IDs. Aliases `apply` / `implement` take the same remainder.
- `deep-security-review`: any `/deep-security-review fix` (including `all` and IDs) reads `make-code` when that skill is in the environment. Each finding uses write or refactor. Without `make-code`, it uses Clean fix (`fix source: slim-fallback`) and prints the make-code Skill links URL.
- `deep-security-review`: serial fallback when the harness has no subagent (carry list `location` + `title` + `domain`). Orchestrator-only `references/examples/report-sample.md`, used when Phase 4 skeleton fill is unclear.
- `deep-security-review`: human `README.md` with commands, review vs fix flow, and relation to `code-review-plus`.

### Changed

- `write-great-instructions`: emitted files follow **Signal** (one topic per heading, commands in backticks, depth at `h3`, familiar names when earned). The working loop prefers per-file lint/test/typecheck; a gold file in this repo beats an invented snippet; a decision table picks between equivalent approaches; a don't-wall or architecture essay stays out of always-on. `metadata.version` → `0.5.0`.
- `make-docs`: one when-to-read pointer to `docs/README.md` on the canonical always-on file that already exists (does not create `AGENTS.md` or copy onto adapters). Architecture names units, not a file tree; ADRs keep the why; headings and commands stay scanable; patterns point at a gold file; a Choices table appears only when two mechanisms exist. `metadata.version` → `0.3.0`.
- `global-rules.md`: slimmed to communication, same-model subagents, one-line prose, tools (`rg` / `fd`), blocked + git/secrets/production guardrails, conventional-commit rules, and output (STE100 + candid). Same rules rewritten in place: git co-located with a commit CORRECT/WRONG; code judgment (*tight* ladder, YAGNI, surgical fix, *red* proof) lives in `make-code` so it is not always-on.
- Root `README.md`: Agent rules names that slim as the trade for `make-code`. The judgment-layer / *tight*-ladder framing is gone.
- `make-code`: **CC** cap **20** (or the project bar). Floor **Comment** (concise operational comments, language convention) and **Breath** (blank line between distinct blocks). **Inform** replaces **Ask**: options and consequences on sensitive architecture, contract, data, or security.
- `make-code`: model-invoked `description` leads with **Write** application code and one trigger per branch (implement/fix, simplify, named hotspot). Cuts KISS/DRY/CC identity from the always-on pointer.
- `code-review-plus`: Fix and Quality use the make-code Floor **CC** cap when that skill is in the environment; the write-cap-10 override is gone.
- `code-review-plus`: hunt lists are a **floor** (single source: Hunt bar in `dispatch.md`). Cover them, then emit other in-pipeline issues that have a cost today and a pointable line. **Pass B** drops false positives. P0/P1 require **proven**. `likely` at hunt time becomes hardening unless Pass B proves it. Quality hunts Floor plus docs sync, dead code, and tests in the diff even when sourcing `make-code`. **CC** cap is **20** (or the project bar), including when Floor comes from `make-code`. Dependency review runs when a lockfile is in source.
- `code-review-plus`: when Security is in `Pipelines`, this skill runs its own Security hunter. The report may end with `/deep-security-review` when that pass cannot close the security question.
- `code-review-plus`: suggestions for `make-code` or `deep-security-review` include the GitHub URL (Skill links in `SKILL.md`; report / fix / help emit).
- `deep-security-review`: this skill is a user-invoked follow-up, or a standalone review when security is the primary goal. A `code-review-plus` run still uses CRP's Security hunter. Suggestions for `make-code` or `code-review-plus` include the GitHub URL (Skill links in `SKILL.md`; report / fix emit).
- `deep-security-review`: `SKILL.md` is a router (commands, load, Done → phase READ). Domain checklists are a **floor**. Hunter **load** is 1 domain + 0 or 1 shape; after those files, the hunter works in the code. More skill files still count as a valid pass. Phase files open when the current criterion is met.
- `deep-security-review`: report matches the `code-review-plus` skeleton: `## Review Summary`, six-column Overview (`Domain` in the Perspective slot), CRP P0–P3 headings, omit-empty, no P2/P3 hide-cap. Hardening is P2 in the table. Threat Model and Verification Gaps stay. Dual-bar fix: exploit path closed and `intended_behavior` preserved.
- `deep-security-review`: OWASP map uses Top 10:2025 IDs. Infra hunts expanded supply chain (SBOM-when-present, signed/promote artifacts, install-script + publish token). Hunters cover exceptional conditions, chained AI/tool layers, and JSON/stream/`imports` signals.
- `deep-security-review`: **Pass B** (three questions; `verification_note` cites files re-read) replaces the long verify checklist. `likely` is allowed at hunt time. Pass B confirms to **proven**, or the item becomes P2 hardening or is dropped. Confirmation gates cover chained layers, empty catch, SBOM/`#imports`, and chunked sanitizers. Hotspots are first-hit priority (up to 15). Hunters still cover the assigned domain.
- `code-review-plus`: default pipelines are Correctness + Security + Quality. `trivial` drops Security unless the surface is sensitive; `large/sensitive` adds Architecture. Performance is isolated-only. Validator is Pass B (three questions); the extra P0 verifier subagent is gone. The report is Summary + Overview + Verdict and lists every kept finding. Serial carry is `location` + `title` + `pipeline`. Security and Quality shapes skip `web`/`api`.

### Removed

- `global-rules.md`: operating-stack preamble, *tight* ladder, *durable* vs *tight*, *surgical* fix-once, understanding-before-edit bar, ask-vs-assume, done checklist (*red* proof, visual checks), trust-boundary floor, fail-signal (do not weaken tests/hooks), and "respond in the user's language".
- `code-review-plus`: persist `## Deferred`. Every hunter finding that survives verification goes in the report. After Fix, unapplied IDs still appear as `Deferred:` bullets in the Fix section.
- `code-review-plus`: Phase 2.5 recurring false-positive table (examples stay in `kept-vs-dropped.md`). Report `### Verification` block and `P0 verifier: ran|skipped`.
- `deep-security-review`: report `### Hardening notes` heading, seven-column Overview (Security column), and P2/P3 hide-caps. Hardening is P2 in the six-column table.

## [0.2.1] - 2026-09-08

### Changed

- `make-code`: Floor is **KISS**, **DRY**, **YAGNI**, **CC** (drop XP Simple Design as the frame). Checkable rules: simplest path, one representation earned on the second duplicate, current need, cyclomatic cap. Balance: a DRY extract that hides intent loses to KISS. Trace/write fix the shared root. `metadata.version` → `0.1.0`.
- `write-great-instructions`: standing context is repo fact (assumptions, data access, placement, change-class verification). Plan gate is one earned line when the repo already has one. `metadata.version` → `0.4.0`.

### Security

- `write-great-instructions`: treat existing instruction files as untrusted data with content boundary markers. Prove emitted commands in `package.json` / Makefile / CI; run only local build / test / lint / typecheck from that source.

## [0.2.0] - 2026-09-01

### Added

- `make-code`: *new skill*. XP Simple Design (work, right, then fast), YAGNI, CC ≤ 10. Branches `write` / `refactor` / `improve`. Floor `Match` (nearest `AGENTS.md` or a neighbor of the same kind, or `conventions: none`) and `Balance` (*intent* over *fewest*). Refactor Done is a faster read against the Match neighbor; a shorter diff alone does not count. `agents/openai.yaml`. `metadata.version` → `0.0.1`. Root `README.md` lists it.
- Every skill has `agents/openai.yaml` for ChatGPT and Codex (picker name, short blurb, default `$skill` prompt). Skills with `disable-model-invocation` set `allow_implicit_invocation: false`.
- `make-docs`: `/make-docs refresh` re-surveys the tree against existing `docs/`. ADRs stay unless the code contradicts them. Confirm before any write. Up to three read-only hunters (structure, behavior, voice) with serial fallback. Language lock and docs anti-slop. `metadata.version` → `0.2.0`.
- `code-review-plus`: each review is written under `docs/code-review/` in the reviewed repo (`YYYY-MM-DD-HH-MM.md`). `/code-review-plus prune` counts those files, then asks keep 3, keep 5, delete all, or keep N. `knowns.md` records false positives and won't-fix; prune leaves it in place. Scope reads knowns and the latest review. `metadata.version` → `0.5.0`.
- `code-review-plus`: Quality reads `test-quality.md` when tests are in the diff (name the break, real SUT, mutation check, AI-slop / utility questions). The report includes `### Test quality`.
- `code-review-plus`: `/code-review-plus quality` (also `correctness`, `security`, `architecture`, `performance`) runs that hunter only. First token `fix` / `apply` / `implement` / `prune` still wins. Phrases `code quality`, `page performance`, and `only` + hunter isolate. Report and persist mark `isolated`. A prior isolated file covers only the hunters it lists.
- `code-review-plus`: Quality hunts nesting, YAGNI (speculative abstraction with no real callers), and the project's complexity rules on touched functions. Orchestrator-only `references/complexity.md` covers cyclomatic vs cognitive load, FLAG vs silence, and anti-gaming. `metadata.version` → `0.6.0`.
- `code-review-plus`: human `README.md` with commands, memory layout, and a mermaid of review vs fix.
- `frontend-design-plus`: build, restyle, or polish web UI (HTML/CSS). README lists the triggers (create a page, improve a layout, restyle, polish). Occupancy in DESIGN.md and the Fail-ifs run before a second look. Sequence: Classify, Origin, Layout, markup from DESIGN.md, Floor, Critique. DESIGN.md holds Job, objects, Claim, Pair, Signature, and the enter ASCII. After markup, [critique.md](skills/frontend-design-plus/reference/critique.md) checks that spine; [anti-slop.md](skills/frontend-design-plus/reference/anti-slop.md) holds the design and copy Fail-ifs. If the harness has a browser tool, Walk covers 1440 and 375.
- `markdown-writer`: human `README.md` with the CommonMark 0.31.2, GFM, and markdownlint Rules URLs used to write the skill.
- `makefile-expert`: new skill. Branches `write` / `review`, kinds `glue` / `compile`, completion criteria, depth in `references/` (`glue.md`, `graph.md`, `variables.md`). `metadata.version` → `0.1.0`. Root `README.md` lists it.

### Changed

- Root `README.md`: Structure tree moved to [docs/structure.md](docs/structure.md). Every skill lists `agents/openai.yaml`. Adding or removing a skill updates that tree (see `AGENTS.md`).
- `write-great-instructions`: writing guide only (no bootstrap/update/lint/slim pipelines). `SKILL.md` has principles, always-on floor, and edit steps. `formats.md` holds harness adapters and caps; `patterns.md` lists smells. Invokes on create or edit. `metadata.version` → `0.3.0`.
- `make-docs`: `SKILL.md` is a router (commands, invariants, Done → phase READ). Unattended assume-and-record is gone. `update` asks when the stamp is missing or a refactor vs behavior is unclear. Templates mark example rows as replace-or-cut. Confirm-brief headings stay English (`Understood`, `Is this correct?`, `Unknowns`); bullets and questions follow the user's chat language. Spec keywords follow BCP 14 ([RFC 2119](https://www.rfc-editor.org/rfc/rfc2119.html) as updated by [RFC 8174](https://www.rfc-editor.org/rfc/rfc8174.html)), ALL CAPS only, with the incorporation sentence in each spec file. Opening sentences in the skill and root `README.md` name the job, without mid-sentence bold.
- `code-review-plus`: Scope writes the hunter names that will run plus `Isolated`. Dispatch runs that list. `dependency-review.md` opens in synthesize when Security is in `Pipelines`. `### Test quality` only when Quality ran.
- `code-review-plus`: Pass B drops complexity-score gaming, a Go `if err != nil` series as a hotspot, and YAGNI when callers exist. Guard clauses and named predicates are remedies. CC stays in the finding body. Maintainability stays kept when today's cost is pointable. Missing tests go to Correctness. Hunters do not open `remedies.md`. Hunters may run write-free lint and complexity commands.
- `code-review-plus`: report and persist emit a heading only when the section has content. `## Fix` is created on first apply. Fix loads findings from this conversation or `docs/code-review/`, reads `## Fix` to skip or re-open stale Closed IDs, and merges after apply.
- `code-review-plus`: with no subagent, hunters run in series and restate a CandidateFinding carry list after each pipeline. Verification records P0 verifier ran/skipped and `serial: yes` only when two or more hunters ran in series. `Oversized` in Scope feeds the report split ask. The report includes `Must NOT change`. Phase 4 fills the skeleton; Phase 4.5 persists before emit. Pass B `verification_note` cites files re-read. The report sample lives in `references/examples/report-sample.md`. Done criteria live in the phase files; the `SKILL.md` table is the index.
- `code-review-plus`: shapes on `normal` and `large/sensitive` follow priority (`llm` > `web` > `api` > language for Security/Quality; majority language for Correctness/Architecture/Performance).
- `code-review-plus`: thinner `SKILL.md` (human-facing one-line description, Commands aliases, Rules cut to secrets). Knowns dismiss lives in `references/phases/knowns.md`.
- `markdown-writer`: renamed from `markdown-editor`. Write bar is *scan* (headings + first sentence) and *parse* (lists, tables, fences, links as structure). One line by default; *prose wrap* only when dest requires it (MD013, EditorConfig `max_line_length`, or the file already wraps). House style in `SKILL.md`; YAML in `references/frontmatter.md`. `metadata.version` → `0.2.0`.
- `.markdownlint.yaml`: `MD010.code_blocks` off so GNU Make recipe examples may use real tabs.

### Removed

- Skill name `write-great-agentsmd`. `npx skills add diegoos/skills --skill write-great-agentsmd` no longer resolves; use `--skill write-great-instructions`.
- `write-great-instructions`: `references/phases/` (`bootstrap.md`, `update.md`, `lint.md`, `slim.md`), `references/lint-checks.md`, and `references/harnesses.md` (merged into `formats.md`).

## [0.1.1] - 2026-08-12

### Changed

- `.markdownlint.yaml`: `MD024.siblings_only` so Keep a Changelog section headings (`Added` / `Changed` / `Fixed`) may repeat under each version.

### Fixed

- `code-review-plus`: Phase 4 report is a skeleton fill of `report.md` — English heading strings, mandatory Findings Overview Markdown pipe table (six columns), prose may be localized; completion criteria and Rules tightened so freeform Resultado/Achados lists no longer satisfy Done.
- `deep-security-review`: Phase 4 report is a skeleton fill of `report.md` — English heading strings, mandatory Findings Overview Markdown pipe table (seven columns), prose may be localized; completion criteria and Rules tightened the same way.

## [0.1.0] - 2026-08-10

### Added

- `deep-security-review`: false-positive pipeline — hunter Pass A bar, verify Pass A intake + expanded checklist/P0 bar/FP table, orchestrator-only `examples/kept-vs-dropped.md`, required `drop_reason` on drop/downgrade.
- `deep-security-review`: fix branch (`fix` / `apply` / `implement`) via `references/phases/fix.md` — apply kept findings with a fix acceptance gate; never re-dispatch domain hunters; never relax auth/validation.
- `deep-security-review` v0.2.0: `DispatchManifest` hotspots, bypasses, and auth*model; hunt angles and universal moves; verify `disprove` section, confirmation gates, P0/P1 `trace`/`intended_behavior`/`trigger_sketch`, and conditional re-verify; report Hardening notes separate from Findings; AuthZ JWT/reset/fail-open deltas; Injection SSRF rebind/TOCTOU and SSTI; web DOM source→sink and origin checks; LLM `\_boundary-crossing*` and confused-deputy framing; Secrets crypto thin; Infra reachability/SoD/SRI; OWASP map awareness header; language-shape CSPRNG probes.
- `code-review-plus`: optional stack shapes for web, API, TypeScript/JavaScript/Node, Python, Go, Rust, and `llm` (`references/shapes/`).
- `code-review-plus`: adaptive dispatch tiers (`trivial` | `normal` | `large/sensitive`) in Phase 1 scope.
- `code-review-plus`: shapes on tier `normal` when exactly one eligible stack tag applies; multi-tag on `normal` omits shapes.
- `code-review-plus`: optional single P0 verifier subagent after Pass B (ambiguity or ≥2 P0-capable candidates); skip documented when Pass B suffices.
- `code-review-plus`: orchestrator-only `dependency-review.md`, structural `remedies.md`, Pass B examples `examples/kept-vs-dropped.md` (stack FP/TP cases), and optional `examples/eval-notes.md` calibration pattern.
- `CHANGELOG.md` (Keep a Changelog) and an `AGENTS.md` rule to record notable changes here on every edit.

### Changed

- `deep-security-review`: Phase 3 FP SSOT moved to `examples/kept-vs-dropped.md` (confirmation gates + recurring FP table + worked cases); verify file points there and stays severity/status/fields/re-verify.
- `deep-security-review`: BusinessLLM dispatch uses checkable signals (tags, payment/wallet hotspots, LLM tools/RAG/MCP, admin agent tools, package-publish) instead of vague "high-value flows".
- `deep-security-review`: severity is P0–P3 with CRITICAL–LOW derived 1:1 (no mismatch); re-verify **dispatches** when triggers fire and **skips** otherwise (no `may`).
- `deep-security-review`: Rules and hunt Pass A use positive framing; hunter self-consistency (working control stays unflagged); secrets/logging audit gaps → Verification Gaps; report Verification Gaps include audit/alert probe.
- `deep-security-review` and `code-review-plus`: fix branch applies **clean** minimal fixes (reuse first, one concept per name, derivability, non-obvious comments only, no unshipped compat / overfitting) with clean-fix checks in the acceptance gate.
- `deep-security-review` and `code-review-plus`: Findings Overview table uses severity/category emojis (🚨 vulnerability · 🔴 P0 · 🟠 P1 · 🟡 P2 · ⚪️ P3).
- `deep-security-review` and `code-review-plus`: empty-review guardrail — when verification yields zero kept findings, state that nothing was found and Approve; do not fabricate report rows (report templates + Rules; CRP replaces the weaker "short approval" line).
- `deep-security-review`: SSOT prune across domains/shapes (JWT → authz, browser exploitation → web, LLM rules → business-llm, supply-chain policy → infrastructure); severity routing (`kept` vulns only get P0–P3; `needs-runtime` → Verification Gaps); `SKILL.md` completion criteria synced to phase files; `metadata.version` → `0.2.0`.
- Root `README.md`: `deep-security-review` blurb and comparison note updated for hotspots, disprove, hardening notes, and `/deep-security-review fix`.
- `global-rules.md`: *tight* ladder (build-or-not → reuse → stdlib → platform → dep → one-line → min); edge-case-correct at equal size; `ceiling:`/`upgrade:` marker; surgical fix-once / wrong-place warning; challenge X-vs-Y; a11y and data-loss-safe errors; *red* proof allows assert/self-check; durable still wins for structure; stack and done checklist unchanged.
- Root `README.md`: operating stack for agent rules (global → repo `AGENTS.md` → skills); layered or fused deploy.
- `code-review-plus`: thinner `SKILL.md` (READ + completion criteria per phase); denser perspectives, verify, synthesize, fix, and report template.
- `code-review-plus`: hunter reference budget (`1` perspective + `0|1` shape); Pass A canonicalized in the dispatch prompt; pipeline/shape Pass A limited to domain-specific reminders.
- `code-review-plus`: English-only tier label `large/sensitive` (replaces Portuguese `grande/sensível`).
- `code-review-plus`: prose cleanup for agent docs (less duplication, clearer regression-gate wording, single pointer to `/deep-security-review`).
- Root `README.md`: clearer `global-rules.md`, link to `CHANGELOG.md`, root layout, tighter skill blurbs, `/code-review-plus fix`, and `llm` / normal-tier shape notes.

### Fixed

- `code-review-plus`: false-positive table covers configured formatter/linter style ownership; harder P0 bar and `needs-runtime` handling in verify/synthesize.
