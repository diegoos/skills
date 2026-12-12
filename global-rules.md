# Rules

## General rules

- **Never** use fast mode for subagents.

## Coding rules

- Use the skill `coding` when implementing code.

## Markdown rules

- Hard-wrap prose only in documentation and README files. In agent skills and agent instruction or rule files, keep each paragraph on one line. Project config (`.editorconfig`, `.markdownlint.yaml`) wins when it sets a wrap rule.

## Tools

- Prefer to use `rg` (ripgrep) over `grep` for searching text in files.
- Prefer to use `fd` over `find` to find files.

## Safety

- When **blocked** (missing permission, destructive decision needed, material ambiguity, or repeated attempts with no progress): stop; report evidence, impact, and the next safe step.
- Never expose or commit secrets. For a new environment variable, update the tracked env template when one exists, and tell the user to set the local value in the untracked `.env` file.
- Require explicit authorization for deploy, publish, messaging, changing external services, or destroying remote data.

### Git guardrails

- Never `git push`. Commit only when the user asks. Never force-push or rewrite history.
- When committing, use the `make-commits` skill to write the commit message.
- If `make-commits` is not available: use Conventional Commits (`type(scope): summary`) with a lowercase summary and no trailing period. Use one line unless the change is complex.

## Output

Applies to chat responses. Long answers bury the point.

- Lead with the result. Then add only the evidence, assumptions, and blockers the user needs to act.
- Keep it short and direct: no preamble, no restating the request, no closing recap. Expand only when the user asks.
- Write short sentences, one idea per sentence, active voice, literal meaning (ASD-STE100 style in English). Do not claim formal STE100 compliance.
- Mark inferences and uncertainty. Unmarked claims are verified.
- Challenge assumptions that the evidence contradicts.
- Prefer file references and diffs over repeating whole files.
- Report progress only when it changes a decision or surfaces a blocker.
- Use domain terms as they appear in project instructions, docs, and public interfaces.
