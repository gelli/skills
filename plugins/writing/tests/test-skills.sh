#!/bin/sh
# Static checks for the writing plugin skills. Run from anywhere:
#   sh plugins/writing/tests/test-skills.sh
# The last check searches the plugin folder for private strings. Pass an
# extended regular expression in the environment variable
# WRITING_PRIVATE_PATTERN to enable it:
#   WRITING_PRIVATE_PATTERN='first-string|second-string' \
#     sh plugins/writing/tests/test-skills.sh
# Without the variable the check is skipped.
set -u
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
skill="$root/skills/technical/SKILL.md"
fail=0

check() { # label expected actual
  if [ "$2" = "$3" ]; then echo "  ok    $1"; else echo "  FAIL  $1: expected '$2', got '$3'"; fail=1; fi
}

has() { # file fixed-string -> yes | no
  if [ -f "$1" ] && grep -q -F -- "$2" "$1"; then printf 'yes'; else printf 'no'; fi
}

hasdesc() { # file fixed-string -> yes | no (description line only)
  if [ -f "$1" ] && grep -m1 '^description:' "$1" | grep -q -F -- "$2"; then printf 'yes'; else printf 'no'; fi
}

echo "technical skill"
if [ -f "$skill" ]; then e=yes; else e=no; fi
check "file exists" yes "$e"
check "frontmatter name: technical" yes "$(has "$skill" 'name: technical')"
check "description names ASD-STE100" yes "$(hasdesc "$skill" 'ASD-STE100')"
check "description scope exclusion" yes "$(hasdesc "$skill" 'Not for chat answers, commit messages, code comments')"
check "description routes primers" yes "$(hasdesc "$skill" 'writing:primer')"
check "rule 11 has no 'knows the field'" no "$(has "$skill" 'knows the field')"
for h in '## 1. Parameters' '## 2. Rules' '## 3. Precedence' '## 4. Output' '## 5. Self-check'; do
  check "heading $h" yes "$(has "$skill" "$h")"
done
for p in '**Reader.**' '**Term source.**' '**Protected text.**' '**Fixed structure.**'; do
  check "parameter $p" yes "$(has "$skill" "$p")"
done
if [ -f "$skill" ]; then
  n=$(sed -n '/^## 2\. Rules/,/^## 3\. Precedence/p' "$skill" | grep -c -E '^[0-9]+\. ')
else
  n=0
fi
check "fourteen numbered rules" 14 "$n"
for ph in 'at most 25 words' 'at most 20 words' 'at most three nouns in a row' \
  'Latin abbreviations' 'contrastive negation' 'current facts' 'approved-word dictionary'; do
  check "phrase '$ph'" yes "$(has "$skill" "$ph")"
done

echo "ticket skill"
tk="$root/skills/ticket/SKILL.md"
if [ -f "$tk" ]; then e=yes; else e=no; fi
check "ticket file exists" yes "$e"
check "ticket frontmatter name: ticket" yes "$(has "$tk" 'name: ticket')"
check "ticket description names update" yes "$(hasdesc "$tk" 'update')"
check "ticket names Done when" yes "$(has "$tk" '"Done when"')"
check "ticket has no generic priority item" no "$(has "$tk" 'when the tracker has one')"
check "ticket has no tracker query" no "$(has "$tk" 'ORDER BY')"
check "ticket bug parts completeness" yes "$(has "$tk" 'unfinished while any of the three')"
for h in '## 1. Ground the facts' '## 2. Find the tracker profile' '## 3. Pick the project' \
  '## 4. Draft' '### Bug tickets' '## 5. Check INVEST, split via SPIDR if it fails' \
  '## 6. Write to the style rules' '## 7. Publish' '## 8. Verify by reading back' \
  '## Updating an existing ticket'; do
  check "ticket heading $h" yes "$(has "$tk" "$h")"
done
for ph in 'writing:technical' 'tracker profile' 'Beams rules' '## Why' '## No-gos' \
  '## Rabbit holes' '## Links' 'negative scenario' 'Steps to reproduce' 'Actual result' \
  'Expected result' 'INVEST' 'SPIDR' '## Acceptance criteria' 'State which profile you use'; do
  check "ticket phrase '$ph'" yes "$(has "$tk" "$ph")"
done
if [ -f "$tk" ]; then
  n=$(sed '1,/^---$/d' "$tk" | grep -c Jira)
else
  n=missing
fi
check "ticket body has no tracker brand name" 0 "$n"

echo "plugin metadata and README"
pj="$root/.claude-plugin/plugin.json"
mj="$root/../../.claude-plugin/marketplace.json"
rd="$root/README.md"
check "plugin.json version 0.2.0" yes "$(has "$pj" '"version": "0.2.0"')"
mv=$(python3 -c 'import json,sys;d=json.load(open(sys.argv[1]));print([p["version"] for p in d["plugins"] if p["name"]=="writing"][0])' "$mj" 2>/dev/null)
check "marketplace writing version 0.2.0" 0.2.0 "$mv"
for s in '**blog-post**' '**primer**' '**writer**' '**technical**' '**ticket**' '/writing:technical' '/writing:ticket'; do
  check "README has $s" yes "$(has "$rd" "$s")"
done
check "README states boundary (technical)" yes "$(has "$rd" '`technical` serves')"
check "README states boundary (writer)" yes "$(has "$rd" '`writer` serves')"

# Private strings: the pattern comes from the environment, so this file holds none.
if [ -z "${WRITING_PRIVATE_PATTERN:-}" ]; then
  echo "  skip  private strings check (WRITING_PRIVATE_PATTERN is not set)"
else
  hits=$(grep -r -i -l -E "$WRITING_PRIVATE_PATTERN" "$root" 2>/dev/null | wc -l | tr -d ' ')
  check "no private strings in plugin folder" 0 "$hits"
fi

if [ "$fail" -ne 0 ]; then echo "SOME SKILL TESTS FAILED"; exit 1; fi
echo "all skill tests passed"
