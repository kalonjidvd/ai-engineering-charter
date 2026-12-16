#!/usr/bin/env bash
# Generates .claude/rules/*.md from .github/instructions/*.instructions.md
# so that Copilot (applyTo) and Claude Code (paths) share the same path-specific rules.
# Usage: ./scripts/sync-claude-rules.sh
set -euo pipefail

src_dir=".github/instructions"
dst_dir=".claude/rules"
mkdir -p "$dst_dir"

for src in "$src_dir"/*.instructions.md; do
  [ -e "$src" ] || continue
  name="$(basename "$src" .instructions.md)"
  glob="$(sed -n 's/^applyTo:[[:space:]]*//p' "$src" | head -n1)"
  {
    echo "---"
    echo "paths:"
    echo "  - ${glob}"
    echo "---"
    echo "<!-- GENERATED from ${src} by scripts/sync-claude-rules.sh — edit the source file instead. -->"
    # drop the source frontmatter (first block between --- lines)
    awk 'BEGIN{fm=0} /^---$/ && fm<2 {fm++; next} fm>=2 {print}' "$src"
  } > "$dst_dir/${name}.md"
  echo "synced: $src -> $dst_dir/${name}.md"
done
