# Scripts

Utilities for testing and installing skills locally.

## `sync-skills.sh`

Copies skill folders from `skills/` into `~/.agents/skills` (or `$AGENTS_SKILLS_DIR`) to test local changes before committing or publishing.

Pass skill names as arguments to copy only those skills; without arguments, the script copies every folder in `skills/` that contains a `SKILL.md`. Use `-p` or `--prune-legacy` to also remove skills archived in `deprecated/` and renamed legacy skills (`make-code`) from the destination while keeping third-party skills intact.

```bash
# Copy all skills
./scripts/sync-skills.sh

# Copy specific skills and remove legacy ones
./scripts/sync-skills.sh --prune-legacy coding code-review
```
