#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$ROOT_DIR/skills"
DEPRECATED_DIR="$ROOT_DIR/deprecated"
DEST_DIR="${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"

# Skills renamed in place (absent from deprecated/)
RENAMED_LEGACY=("make-code")

usage() {
  cat <<'EOF'
Usage: sync-skills.sh [--prune-legacy] [skill ...]

Options:
  -p, --prune-legacy  Remove deprecated or renamed skills from this repo in destination
  -h, --help          Show this help
EOF
}

prune_legacy=false
skills=()

while [[ "$#" -gt 0 ]]; do
  case "$1" in
    -p|--prune-legacy)
      prune_legacy=true
      shift
      ;;
    -h|--help)
      usage

      exit 0
      ;;
    --)
      shift
      skills+=("$@")

      break
      ;;
    -*)
      echo "error: unknown option: $1" >&2
      usage >&2

      exit 1
      ;;
    *)
      skills+=("$1")
      shift
      ;;
  esac
done

if [[ ! -d "$SRC_DIR" ]]; then
  echo "error: skills directory not found: $SRC_DIR" >&2

  exit 1
fi

mkdir -p "$DEST_DIR"

copy_skill() {
  local name="$1"
  local src="$SRC_DIR/$name"
  local dest="$DEST_DIR/$name"

  if [[ ! -f "$src/SKILL.md" ]]; then
    echo "error: skill not found (missing SKILL.md): $src" >&2

    return 1
  fi

  rm -rf -- "$dest"
  cp -R -- "$src" "$dest"

  echo "copied: $name -> $dest"
}

remove_legacy_skill() {
  local name="$1"
  local dest="$DEST_DIR/$name"

  [[ -f "$SRC_DIR/$name/SKILL.md" ]] && return 0

  if [[ -e "$dest" || -L "$dest" ]]; then
    rm -rf -- "$dest"
    echo "removed legacy: $name -> $dest"
  fi
}

prune_legacy_skills() {
  if [[ -d "$DEPRECATED_DIR" ]]; then
    for dir in "$DEPRECATED_DIR"/*/; do
      [[ -d "$dir" ]] || continue
      remove_legacy_skill "$(basename "$dir")"
    done
  fi

  for name in "${RENAMED_LEGACY[@]}"; do
    remove_legacy_skill "$name"
  done
}

if [[ "${#skills[@]}" -gt 0 ]]; then
  for name in "${skills[@]}"; do
    copy_skill "$name"
  done
else
  for dir in "$SRC_DIR"/*/; do
    [[ -f "${dir}SKILL.md" ]] || continue
    copy_skill "$(basename "$dir")"
  done
fi

if [[ "$prune_legacy" == true ]]; then
  prune_legacy_skills
fi
