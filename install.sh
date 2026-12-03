#!/usr/bin/env bash
# Lives at the repo root on purpose: mirrors the owner's apple-design-skills repo layout.
# Install the tuff-designs skill family for BOTH Claude Code (~/.claude/skills)
# and Codex (~/.agents/skills) on macOS / Linux, via symlinks (so `git pull` propagates).
# Re-runnable. Removes links left under retired names and moves an old copied `sigma-designs`
# folder to a backup OUTSIDE the skills dir (backups inside a skills dir still load as skills);
# never touches other files.
set -euo pipefail

SCRIPT_DIR="$(dirname "$0")"
[ -d "$SCRIPT_DIR/skills" ] || { echo "skills/ folder not found next to this script." >&2; exit 1; }
REPO_SKILLS="$(cd "$SCRIPT_DIR/skills" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"
SKIPPED=()

# Skill names this repo used before (2026-12 renames: project names -> style names, then
# Sigma Designs -> Tuff Designs). Old symlinks with these names are removed when they point at
# this checkout under either of its historical layouts.
LEGACY_NAMES=(
  sigma-designs sigma-designs-dashboard sigma-designs-glass-console sigma-designs-living-glass
  sigma-designs-sky-velvet sigma-designs-sketchbook akademiya-ai-school-design sparkle-express-design
)

# True for the July single-skill copy: name: sigma-designs frontmatter + orb-recipe.md beside it.
is_old_family_copy() {
  [ -f "$1/SKILL.md" ] && [ -f "$1/orb-recipe.md" ] && grep -qE '^name:[[:space:]]*sigma-designs[[:space:]]*$' "$1/SKILL.md"
}

case "${1:-}" in
  "") targets=("$HOME/.claude/skills" "$HOME/.agents/skills") ;;
  --codex-only) targets=("$HOME/.agents/skills") ;;
  *) echo "Usage: $0 [--codex-only]" >&2; exit 2 ;;
esac
[ "$#" -le 1 ] || { echo "Usage: $0 [--codex-only]" >&2; exit 2; }

retire_legacy() {
  local T="$1" BACKUP_ROOT legacy link old dest
  BACKUP_ROOT="$(dirname "$T")/skills-backup"
  for legacy in "${LEGACY_NAMES[@]}"; do
    link="$T/$legacy"
    if [ -L "$link" ]; then
      old="$(readlink "$link")"
      if [ "$old" = "$REPO_SKILLS/$legacy" ] || [ "$old" = "${REPO_SKILLS%/skills}/$legacy" ]; then
        rm "$link"
        echo "  removed renamed (was -> $old): $legacy"
      fi
    elif [ -d "$link" ] && [ "$legacy" = "sigma-designs" ] && is_old_family_copy "$link"; then
      mkdir -p "$BACKUP_ROOT"
      dest="$BACKUP_ROOT/$legacy.pre-family-$STAMP"
      mv "$link" "$dest"
      echo "  backed up old copy: $link -> $dest"
    elif [ -e "$link" ]; then
      echo "  skip (not ours, retired name): $link" >&2
      SKIPPED+=("$link")
    fi
  done
}

# Older Codex installs also searched their private skills directory. Retire the
# old name there, and keep one shared copy of each current skill for discovery.
private_codex_skills="${CODEX_HOME:-$HOME/.codex}/skills"
if [ -d "$private_codex_skills" ] && ! [ "$private_codex_skills" -ef "$HOME/.agents/skills" ]; then
  retire_legacy "$private_codex_skills"
fi

for T in "${targets[@]}"; do
  mkdir -p "$T"
  echo
  echo "Target: $T"
  retire_legacy "$T"
  for d in "$REPO_SKILLS"/*/; do
    name="$(basename "$d")"
    src="${d%/}"
    link="$T/$name"
    if [ -L "$link" ]; then
      old="$(readlink "$link")"
      if [ "$old" = "$src" ]; then
        echo "  ok (linked): $name"
      else
        rm "$link"
        ln -s "$src" "$link"
        echo "  relinked (was -> $old): $name"
      fi
    elif [ -e "$link" ]; then
      echo "  skip (not ours): $link" >&2
      SKIPPED+=("$link")
    else
      ln -s "$src" "$link"
      echo "  linked: $name"
    fi
  done
done

echo
if [ "${#SKIPPED[@]}" -eq 0 ]; then
  echo "Skipped: nothing skipped."
else
  echo "Skipped (not ours, left untouched):"
  printf '  %s\n' "${SKIPPED[@]}"
fi
echo
echo "Done. Restart Claude Code / Codex to load the skills. Update later with: git pull"
