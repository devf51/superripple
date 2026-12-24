#!/usr/bin/env bash
# Self-check for skills/: every skill has valid frontmatter whose name matches
# its folder, every rules/ and references/ file it links to is present, every
# superripple:<name> reference names a skill that exists, and no file mentions a
# removed skill or an old docs path.
# Usage: tests/skill-refs.sh
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
bad() { echo "FAIL $1"; fail=1; }

for dir in skills/*/; do
  name=$(basename "$dir")
  file="${dir}SKILL.md"
  if [ ! -f "$file" ]; then bad "$name has no SKILL.md"; continue; fi
  [ "$(head -n 1 "$file")" = "---" ] || bad "$name: frontmatter does not start on line 1"
  front=$(head -n 12 "$file")
  grep -qx "name: $name" <<<"$front" || bad "$name: frontmatter name does not match the folder"
  grep -q '^description: .' <<<"$front" || bad "$name: no description"
  while read -r link; do
    [ -z "$link" ] || [ -f "$dir$link" ] || bad "$name links to $link, which is missing"
  done < <(grep -oE '\]\((\./)?(rules|references)/[A-Za-z0-9_./-]+\.md' "$file" | sed 's/^](//' | sort -u)
done

files=(README.md CLAUDE.md skills hooks)
while read -r ref; do
  [ -d "skills/$ref" ] || bad "superripple:$ref is referenced but skills/$ref does not exist"
done < <(grep -rhoE 'superripple:[a-z][a-z-]*[a-z]' "${files[@]}" | sed 's/^superripple://' | sort -u)

# Old docs paths may appear only in managing-docs, which explains how to handle them.
gone='systematic-debugging|requesting-code-review|backend-architect|database-architect|builder-check-prompt|docs/plans/|docs/specs/'
hits=$(grep -rnE "$gone" "${files[@]}" | grep -v '^skills/managing-docs/' || true)
[ -z "$hits" ] || { bad "removed skill or old docs path still mentioned:"; echo "$hits"; }

[ "$fail" = 0 ] && echo "ok   $(find skills -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ') skills, all references resolve"
exit "$fail"
