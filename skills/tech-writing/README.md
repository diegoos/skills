# Tech writing

This skill writes, rewrites, or reviews technical prose in English and Brazilian Portuguese (PTS). The rules adapt ASD-STE100 Issue 9 for clarity and remove AI patterns. Other languages fall back to the general rules.

Use this skill for docs, READMEs, procedures, runbooks, guides, error messages, pull request descriptions, and technical reports. It controls prose style and keeps the document's sections and template intact. It skips code, marketing copy, Markdown linting, non-technical prose, and `docs/` structure.

## Install

```bash
npx skills add diegoos/skills --skill tech-writing
```

Or ask your agent to install it:

```text
Install the `tech-writing` skill globally from https://github.com/diegoos/skills/tree/main/skills/tech-writing
```

Then ask in plain language, for example "Rewrite this runbook to be clearer and direct". See the [root README](../../README.md) for more examples.

## How it works

1. Load [`references/general.md`](references/general.md) and the language files. Pick Pragmatic or Strict mode, and infer the document type to set register and English contractions.
2. Classify each passage as a procedure (20-word limit, imperative) or a description (25-word limit, active voice).
3. List the source propositions and build a terms table so each item keeps one name.
4. Draft the text or per-violation rewrites, and keep every fact, condition, number, qualifier, and verb object.
5. Run the human pass and a literal scan across the full document to remove prose dashes (`—`, `–`, ` -- `), AI-filler words and calques (such as `prontidão` or abstract `readiness`), trailing gerund/`-ing` tails, `Not X but Y` contrasts, one-line closers, forced triads, and decorative bold labels.
6. Verify the draft against the propositions and checklists. Redo earlier steps for fixable failures, and flag only items that cannot change without a change in meaning.
7. Return the output for the task.

## Modes

| Mode | When |
| --- | --- |
| Pragmatic (default) | Software docs, READMEs, guides, runbooks, and PR descriptions. This mode accepts standard field terms and applies all grammar, structure, and anti-AI-slop rules. |
| Strict | Explicit ASD-STE100 or controlled-vocabulary compliance. English checks use the user's copy of the official dictionary (Part 2), and compliance claims require that check. |

## Output

- Write or rewrite: return the final text only, plus a flag list if any item cannot change without a change in meaning.
- Review (text or file): return one line per violation (`section | original text | rewrite`) and leave the file unchanged.
- File (write or rewrite): edit prose in place and print the flag list in the reply. Code blocks, inline code, commands, paths, identifiers, link targets, and YAML frontmatter stay unchanged.

## Files

- [`SKILL.md`](SKILL.md): inputs, scope, workflow steps, and output rules.
- [`references/general.md`](references/general.md): shared STE rules, human pass, and checklist.
- [`references/en/rules.md`](references/en/rules.md): English grammar, contractions by document type, and checklist.
- [`references/en/substitutions.md`](references/en/substitutions.md): English plain replacements, meaning traps, and AI filler.
- [`references/pt-br/regras.md`](references/pt-br/regras.md): Brazilian Portuguese (PTS) grammar, safety notices, and checklist.
- [`references/pt-br/substituicoes.md`](references/pt-br/substituicoes.md): Brazilian Portuguese plain replacements, meaning traps, and AI filler.
- [`agents/openai.yaml`](agents/openai.yaml): picker display name and invocation settings.

## Related

[`tech-docs`](../tech-docs/README.md) uses this skill when it is installed to write and check technical prose under `docs/`.
