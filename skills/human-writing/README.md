# human-writing

Writes, rewrites, or audits prose so it reads like a real person wrote it, without AI writing patterns in English or Brazilian Portuguese.

## Modes

| Mode | When to use | Output |
| --- | --- | --- |
| `Write` | Drafting new emails, posts, essays, messages, or copy from notes | Short lead-in sentence plus final text, or one concise sentence for file/page edits |
| `Rewrite` | Editing a draft to remove AI tells while keeping the writer's voice | Short lead-in sentence plus final text, or one concise sentence for file/page edits |
| `Detect` | Auditing a draft for AI patterns without rewriting | Quoted lines, pattern names, and short fixes |

## `human-writing` vs `tech-writing`

Use `human-writing` for general prose, emails, posts, essays, bios, copy, and messages where voice, grammatical person, and natural cadence matter. Use [`tech-writing`](../tech-writing/) for technical documentation, runbooks, and specs that follow controlled STE/PTS rules.

## Files

```text
skills/human-writing/
├── SKILL.md
├── README.md
├── agents/
│   └── openai.yaml
└── references/
    ├── patterns.md
    ├── pt-br.md
    ├── en.md
    └── checklist.md
```
