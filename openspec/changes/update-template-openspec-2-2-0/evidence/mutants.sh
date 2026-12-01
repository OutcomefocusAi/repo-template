#!/usr/bin/env bash
# Mutation pass for update-template-openspec-2-2-0 (task 5.2). Applies one literal mutant at a time
# to a scratch clone of the repository (with the working tree's scripts copied over), runs
# scripts/test-template-scripts.sh, and prints KILLED (some self-test fails) or SURVIVED.
# A replacement that does not match exactly once is an ERROR. Writes only under mktemp.
# Usage: mutants.sh [repo-dir]   (default: the current repository)
set -uo pipefail
src=$(git -C "${1:-.}" rev-parse --show-toplevel)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
table=$work/mutants.py
cat > "$table" <<'PY'
P, S, D = "scripts/check-openspec-pin.sh", "scripts/check-openspec-skills.sh", "scripts/check-em-dash.sh"
M = [
 ("m01 composite action action.yml not scanned", P, " .github/actions/**/action.yml .github/actions/**/action.yaml; do", " .github/actions/**/action.yaml; do"),
 ("m02 composite action action.yaml not scanned", P, " .github/actions/**/action.yml .github/actions/**/action.yaml; do", " .github/actions/**/action.yml; do"),
 ("m03 globstar off (one directory level only)", P, "shopt -s nullglob globstar", "shopt -s nullglob"),
 ("m04 config branch with arguments removed", P, 'cfgw+="|npm([[:space:]]+$tok)*[[:space:]]+(config|c)([[:space:]]+$tok)*[[:space:]]+(set|edit)([[:space:]]|$)"', ":"),
 ("m05 no arguments before config", P, "npm([[:space:]]+$tok)*[[:space:]]+(config|c)", "npm[[:space:]]+(config|c)"),
 ("m06 no arguments after config", P, '(config|c)([[:space:]]+$tok)*[[:space:]]+(set|edit)([[:space:]]|$)"', '(config|c)[[:space:]]+(set|edit)([[:space:]]|$)"'),
 ("m07 options-before-set branch removed", P, 'cfgw+="|npm([[:space:]]+-[^[:space:];&|]*([[:space:]]+$val)?)+[[:space:]]+set([[:space:]]|$)"', ":"),
 ("m08 option value word before set not allowed", P, "([[:space:]]+$val)?)+", ")+"),
 ("m09 argument tokens may cross shell separators", P, "tok='[^[:space:];&|]+'", "tok='[^[:space:]]+'"),
 ("m10 option value may start with a dash", P, "val='[^-[:space:];&|][^[:space:];&|]*'", "val='[^[:space:];&|]+'"),
 ("m11 plain config patterns dropped from the alternatives", P, 'cfgw="npmrc|npm[[:space:]]+(config|c)[[:space:]]+(set|edit)|npm[[:space:]]+set([[:space:]]|$)"', 'cfgw="npmrc"'),
 ("m12 unversioned mention not reported as such", P, 'if [[ "${hit#*:}" != *@fission-ai/openspec@* ]]; then', "if false; then"),
 ("m13 mention search case-sensitive", P, "grep -niF '@fission-ai/openspec'", "grep -nF '@fission-ai/openspec'"),
 ("m14 mention search needs @version", P, "grep -niF '@fission-ai/openspec' \"$f\"", "grep -niF '@fission-ai/openspec@' \"$f\""),
 ("m15 more than one install allowed", P, 'if [ "$installs" -gt 1 ]; then', "if false; then"),
 ("m16 router not in the stamp scan", P, "for f in .agents/skills/openspec/SKILL.md .agents/skills/openspec-*/SKILL.md; do", "for f in .agents/skills/openspec-*/SKILL.md; do"),
 ("m17 missing router SKILL.md not skipped", P, 'if [ -f "$f" ]; then skills+=', "if true; then skills+="),
 ("m18 Sources row label names only openspec-*", P, "'^\\| `\\.agents/skills/openspec/` and `\\.agents/skills/openspec-\\*/` \\|'", "'^\\| `\\.agents/skills/openspec-\\*/` \\|'"),
 ("m19 router not listed in the skills check", S, ".agents/skills/.openspec-target .agents/skills/openspec .agents/skills/openspec-*; do", ".agents/skills/.openspec-target .agents/skills/openspec-*; do"),
 ("m20 skills check lists openspec* (claims look-alikes)", S, ".agents/skills/.openspec-target .agents/skills/openspec .agents/skills/openspec-*; do", ".agents/skills/.openspec-target .agents/skills/openspec*; do"),
 ("m21 extra-file hint without the openspec name", S, "does not generate this file. Fix: delete it, or keep a custom skill under a name other than 'openspec' that", "does not generate this file. Fix: delete it, or keep a custom skill under a name that"),
 ("m22 untracked-file hint without the openspec name", S, "is not committed. Fix: delete it, or keep a custom skill under a name other than 'openspec' that", "is not committed. Fix: delete it, or keep a custom skill under a name that"),
 ("m23 em-dash router exclusion removed", D, "  ':(exclude,glob).agents/skills/openspec/**' \\\n", ""),
 ("m24 em-dash exclusion widened to openspec*/**", D, ".agents/skills/openspec/**'", ".agents/skills/openspec*/**'"),
 ("m25 em-dash exclusion widened to openspec*", D, ".agents/skills/openspec/**'", ".agents/skills/openspec*'"),
]
PY
count=$(python3 -c "exec(open('$table').read()); print(len(M))")
echo "mutants.sh at $(git -C "$src" rev-parse HEAD)"
echo "unmutated: $("$src/scripts/test-template-scripts.sh" 2>&1 | tail -n1)"
killed=0
for ((i = 0; i < count; i++)); do
  d="$work/m$i"; git clone -q "$src" "$d"; cp "$src"/scripts/*.sh "$d/scripts/"
  if ! name=$(python3 - "$table" "$i" "$d" <<'PY'
import sys
exec(open(sys.argv[1]).read())
name, f, old, new = M[int(sys.argv[2])]
p = sys.argv[3] + "/" + f
s = open(p).read()
if s.count(old) != 1:
    print(name); sys.exit("pattern found %d times" % s.count(old))
open(p, "w").write(s.replace(old, new)); print(name)
PY
  ); then echo "ERROR    $name"; rm -rf "$d"; continue; fi
  out=$(cd "$d" && scripts/test-template-scripts.sh 2>&1)
  first=$(grep -m1 '^FAIL' <<<"$out")
  if [ -n "$first" ]; then killed=$((killed + 1)); echo "KILLED   $name | $(tail -n1 <<<"$out") | first: ${first#FAIL }"
  else echo "SURVIVED $name | $(tail -n1 <<<"$out")"; fi
  rm -rf "$d"
done
echo "$killed/$count mutants killed"
