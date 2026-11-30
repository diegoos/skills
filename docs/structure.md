# Structure

Every skill under `skills/<name>/` ships `SKILL.md` and `agents/openai.yaml` (ChatGPT/Codex picker name, short blurb 25–64 characters, `allow_implicit_invocation`). Skills with `disable-model-invocation: true` set `allow_implicit_invocation: false`. Optional: `references/` or `reference/`, human `README.md`, `PATTERNS.md`. A discontinued skill keeps that shape under `deprecated/<name>/` and is not installed.

```text
.
├── AGENTS.md               # Policy for agents working in this repo
├── CHANGELOG.md            # Keep a Changelog
├── global-rules.md         # Global agent defaults (layered or fused with repo AGENTS.md)
├── README.md
├── docs/
│   └── structure.md        # This layout
├── scripts/
│   ├── README.md           # Local helper scripts
│   └── sync-skills.sh      # Copies skills/ to ~/.agents/skills and prunes legacy ones
├── skills/
│   ├── write-great-instructions/ # Writing guide for harness instruction files
│   │   ├── SKILL.md            # Principles, floor, how to write an edit
│   │   ├── README.md
│   │   ├── agents/openai.yaml
│   │   └── references/
│   │       ├── formats.md      # path, frontmatter, attach, adapter per harness
│   │       └── patterns.md     # works vs anti-pattern smells
│   ├── code-review/            # Fast single-pass PR/diff/commit review (bugs, security, quality)
│   │   ├── SKILL.md            # Single-pass workflow: scope, 5-axis hunt, self-verify, report
│   │   ├── README.md           # Human: usage, flow, vs code-review-plus
│   │   ├── agents/openai.yaml
│   │   └── references/
│   │       └── checklists.md   # Optional cues: security, false positives, performance, remedies, deps
│   ├── code-review-plus/       # PR/diff review (bugs, security, quality)
│   │   ├── SKILL.md            # Router: review vs fix|fix all|ids vs prune vs help
│   │   ├── README.md           # Human: flow, memory, commands
│   │   ├── agents/openai.yaml
│   │   └── references/
│   │       ├── phases/         # save, scope, dispatch, verify, synthesize, persist, knowns, fix, prune, help
│   │       ├── perspectives/   # correctness, security, architecture, quality, performance
│   │       ├── shapes/         # ts/js/node, python, go, rust, llm (optional, ≤1 per hunter)
│   │       ├── examples/       # kept-vs-dropped, report-sample
│   │       ├── test-quality.md # tests already in the diff (Quality)
│   │       ├── dependency-review.md
│   │       ├── remedies.md
│   │       └── templates/      # final report
│   ├── coding/                 # Least new code: scope, reuse order, check, Floor
│   │   ├── README.md           # Human: reuse order, check, floor, files
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   ├── make-changelog/         # CHANGELOG.md: init / update / bump
│   │   ├── SKILL.md
│   │   ├── agents/openai.yaml
│   │   └── references/
│   │       └── standing.md     # Block for AGENTS.md / CLAUDE.md
│   ├── make-commits/           # Conventional Commits: draft / commit / amend
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   ├── make-skill/             # Reference for authoring and editing agent skills
│   │   ├── SKILL.md            # Workflow: repeat, invocation, description, files, steps, prune, cases, check
│   │   ├── cases.md            # Trigger and functional cases for this skill
│   │   ├── README.md           # What the skill does, and the files
│   │   ├── agents/openai.yaml
│   │   ├── assets/
│   │   │   └── SKILL.template.md # Minimal skill to copy
│   │   └── references/
│   │       ├── evaluation.md   # Trials, iteration, claimed gains
│   │       ├── example.md      # Request to finished skill, weak and strong at each step
│   │       ├── example-router.md # User invocation, a router, and a shared reference
│   │       ├── mechanics.md    # Frontmatter, layout, dependencies, inputs and outputs, failures, scripts, security
│   │       └── principles.md   # Authority for pointers, criteria, leading words, negation, pruning, size
│   ├── makefile-expert/        # GNU Make: write / review
│   │   ├── SKILL.md
│   │   ├── agents/openai.yaml
│   │   └── references/         # glue, graph, variables
│   ├── markdown-writer/        # Write Markdown
│   │   ├── SKILL.md
│   │   ├── README.md           # Spec and lint pointers (human)
│   │   ├── agents/openai.yaml
│   │   └── references/         # frontmatter
│   ├── sass-with-bem/          # Write Sass/SCSS with flat BEM
│   │   ├── SKILL.md
│   │   ├── agents/openai.yaml
│   │   └── references/
│   │       ├── conventions.md
│   │       └── examples.md
│   └── tech-docs/              # SSOT technical docs, ADRs, and redundant doc cleanup
│       ├── SKILL.md            # SSOT rule, audit/init/update/adr steps, boundaries
│       ├── README.md
│       ├── agents/openai.yaml
│       └── references/
│           ├── ssot-audit.md   # Keep / trim / remove rules and user confirmation flow
│           └── templates.md    # Lean templates and writing rules
├── deprecated/                 # Discontinued skills; not installed
│   ├── deep-security-review/   # Deep security review
│   │   ├── SKILL.md
│   │   ├── README.md           # Human: commands, flow, vs code-review-plus
│   │   ├── agents/openai.yaml
│   │   └── references/
│   │       ├── phases/         # plan, hunt, verify-and-synthesize, fix
│   │       ├── templates/      # final report
│   │       ├── domains/        # authz, injection, secrets, infra, business-llm
│   │       ├── shapes/         # api, web, languages, cloud, llm, …
│   │       ├── examples/       # gates, FP table, kept-vs-dropped, report-sample
│   │       └── optional/       # OWASP map (on request)
│   ├── frontend-design-plus/   # Visual frontend: greenfield / redesign / polish
│       ├── SKILL.md
│       ├── README.md
│       ├── agents/openai.yaml
│       └── reference/          # critique, DESIGN.md spec, Operate recipes
│   └── make-docs/              # Archived; replaced by skills/tech-docs
│       ├── SKILL.md
│       ├── README.md
│       ├── agents/openai.yaml
│       └── references/         # phases, hunters, examples, language, anti-slop, templates
└── .opencode/                  # Optional OpenCode agents (not part of the skills contract)
    └── agents/
        ├── ask.md              # Read-only
        └── reviewer.md         # Single-pass review
```
