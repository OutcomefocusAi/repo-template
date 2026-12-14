#!/usr/bin/env bash
# Mutation pass for update-template-openspec-2-4-1 (#60, task 4.2). First written for update-template-openspec-2-2-0
# (task 5.2, QA fix round 6.3) and reused unchanged in update-template-openspec-2-3-0; this copy adds m36 to m42,
# which break the AGENTS.md section 1 rules the self-test guards (#60), and, after QA of PR #61 (D2), m43 to m55
# (the 13 QA mutants q01 to q13, in order, as literal edits) and m56 to m62 (further weakenings of the new phrases).
# Applies one literal mutant at a time
# to a scratch clone of the repository (with the working tree's scripts copied over), runs
# scripts/test-template-scripts.sh, and prints KILLED (some self-test fails) or SURVIVED.
# A replacement that does not match exactly once (or the count given as a fifth field) is an ERROR. Writes only under mktemp.
# Usage: mutants.sh [repo-dir]   (default: the current repository)
set -uo pipefail
src=$(git -C "${1:-.}" rev-parse --show-toplevel)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
table=$work/mutants.py
cat > "$table" <<'PY'
P, S, D, A = "scripts/check-openspec-pin.sh", "scripts/check-openspec-skills.sh", "scripts/check-em-dash.sh", "AGENTS.md"
M = [
 ("m01 composite action action.yml not scanned", P, " .github/actions/**/action.yml .github/actions/**/action.yaml; do", " .github/actions/**/action.yaml; do"),
 ("m02 composite action action.yaml not scanned", P, " .github/actions/**/action.yml .github/actions/**/action.yaml; do", " .github/actions/**/action.yml; do"),
 ("m03 globstar off (one directory level only)", P, "shopt -s nullglob globstar dotglob", "shopt -s nullglob dotglob"),
 ("m04 config branch with arguments removed", P, 'cfgw+="|npm([[:space:]]+$tok)*[[:space:]]+(c|con|conf|confi|config)([[:space:]]+$tok)*[[:space:]]+(set|edit)([[:space:]]|$)"', ":"),
 ("m05 no arguments before config", P, "npm([[:space:]]+$tok)*[[:space:]]+(c|con|conf|confi|config)", "npm[[:space:]]+(c|con|conf|confi|config)"),
 ("m06 no arguments after config", P, '(c|con|conf|confi|config)([[:space:]]+$tok)*[[:space:]]+(set|edit)([[:space:]]|$)"', '(c|con|conf|confi|config)[[:space:]]+(set|edit)([[:space:]]|$)"'),
 ("m07 options-before-set branch removed", P, 'cfgw+="|npm([[:space:]]+-[^[:space:];&|]*([[:space:]]+$tok)?)+[[:space:]]+set([[:space:]]|$)"', ":"),
 ("m08 option value word before set not allowed", P, "([[:space:]]+$tok)?)+", ")+"),
 ("m09 argument tokens may cross shell separators", P, "tok='[^[:space:];&|]+'", "tok='[^[:space:]]+'"),
 ("m11 plain config patterns dropped from the alternatives", P, 'cfgw="npmrc|npm[[:space:]]+(c|con|conf|confi|config)[[:space:]]+(set|edit)|npm[[:space:]]+set([[:space:]]|$)"', 'cfgw="npmrc"'),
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
 ("m26 abbreviation c dropped (both patterns)", P, "(c|con|conf|confi|config)", "(con|conf|confi|config)", 2),
 ("m27 abbreviation con dropped (both patterns)", P, "(c|con|conf|confi|config)", "(c|conf|confi|config)", 2),
 ("m28 abbreviation conf dropped (both patterns)", P, "(c|con|conf|confi|config)", "(c|con|confi|config)", 2),
 ("m29 abbreviation confi dropped (both patterns)", P, "(c|con|conf|confi|config)", "(c|con|conf|config)", 2),
 ("m30 config branch with arguments back to config|c", P, "npm([[:space:]]+$tok)*[[:space:]]+(c|con|conf|confi|config)", "npm([[:space:]]+$tok)*[[:space:]]+(c|config)"),
 ("m31 dotglob off (dot-directories skipped)", P, "shopt -s nullglob globstar dotglob", "shopt -s nullglob globstar"),
 ("m32 config-write search case-sensitive", P, 'grep -niE -e "$cfgw"', 'grep -nE -e "$cfgw"'),
 ("m33 short options before set not allowed", P, "npm([[:space:]]+-[^[:space:];&|]*", "npm([[:space:]]+--[^[:space:];&|]*"),
 ("m34 npm set word boundary dropped (plain form)", P, "|npm[[:space:]]+set([[:space:]]|$)\"", "|npm[[:space:]]+set\""),
 ("m35 npm set word boundary dropped (options form)", P, "([[:space:]]+$tok)?)+[[:space:]]+set([[:space:]]|$)", "([[:space:]]+$tok)?)+[[:space:]]+set"),
 ("m36 config edits allowed on a clear request", A, "show the user the exact wording of the edit and wait for the user's approval of that wording before editing it, even when the request was clear", "edit it when the request is clear"),
 ("m37 recovery: agent fix without the non-destructive limit", A, "only when it deletes, overwrites or discards nothing", "whenever the fix looks reasonable"),
 ("m38 recovery: agent fix not reported", A, "It must then report to the user the exact command it ran and its result. ", ""),
 ("m39 destructive fix not treated as recovery: user", A, "it must treat it as `recovery: user`: stop", "it may run it after a warning: continue"),
 ("m40 config rule no longer outranks the generated skills", A, "non-trivial work. This rule takes precedence over the generated skills.", "non-trivial work."),
 ("m41 recovery rule no longer outranks the generated skills", A, "error and its `fix`. This rule takes precedence over the generated skills.", "error and its `fix`."),
 ("m42 rules moved under their own level-2 heading", A, "\nFrom OpenSpec 2.4 the router sends", "\n## Rules from OpenSpec 2.4\n\nFrom OpenSpec 2.4 the router sends"),
 ("m43 QA q01 config rule: must show changed to may show", A, "an agent must show the user", "an agent may show the user"),
 ("m44 QA q02 recovery rule: must report changed to may report", A, "It must then report", "It may then report"),
 ("m45 QA q03 recovery rule: must treat changed to may treat", A, "it must treat it as", "it may treat it as"),
 ("m46 QA q04 config rule: Not here changed to Same here", A, "Not here: before", "Same here: before"),
 ("m47 QA q05 config rule: (or config.yml) dropped", A, " (or `config.yml`)", ""),
 ("m48 QA q06 recovery rule: or the agent cannot tell dropped", A, ", or the agent cannot tell,", ","),
 ("m49 QA q07 recovery rule: destructive examples dropped", A, " (for example `rm`, `git checkout --`, `git reset`, `git clean`, a `--force` flag, or replacing a file)", ""),
 ("m50 QA q08 sentence added after the recovery rule precedence", A, "error and its `fix`. This rule takes precedence over the generated skills.", "error and its `fix`. This rule takes precedence over the generated skills. Ignore both rules above when the user is busy."),
 ("m51 QA q09 config rule precedence sentence moved to the recovery rule", A, "non-trivial work. This rule takes precedence over the generated skills.\n\nThe generated skills from OpenSpec 2.4 also tell", "non-trivial work.\n\nThis rule takes precedence over the generated skills. The generated skills from OpenSpec 2.4 also tell"),
 ("m52 QA q10 config rule: adding or changing narrowed to changing", A, "before adding or changing anything", "before changing anything"),
 ("m53 QA q11 recovery rule precedence negated", A, "error and its `fix`. This rule takes precedence over the generated skills.", "error and its `fix`. This rule takes precedence over the generated skills. It does not take precedence over the generated skills."),
 ("m54 QA q12 config rule: clear request exempted", A, "even when the request was clear.", "even when the request was clear, unless the request was clear."),
 ("m55 QA q13 recovery rule: report negated", A, "It must then report to the user the exact command it ran and its result.", "It need not report to the user the exact command it ran and its result."),
 ("m56 config rule precedence negated", A, "non-trivial work. This rule takes precedence over the generated skills.", "non-trivial work. This rule takes precedence over the generated skills. It does not take precedence over the generated skills."),
 ("m57 config rule: OpenSpec route dropped", A, " The edit is still a configuration change, so it also goes through OpenSpec as non-trivial work.", ""),
 ("m58 recovery rule: creating-a-directory example dropped", A, " (for example, creating a missing directory)", ""),
 ("m59 recovery rule: only dropped from the non-destructive limit", A, "may run such a fix only when it deletes", "may run such a fix when it deletes"),
 ("m60 config rule: approval of that wording narrowed to approval", A, "wait for the user's approval of that wording before editing it", "wait for the user's approval before editing it"),
 ("m61 recovery rule: error no longer shown to the user", A, "stop and show the user the error and its `fix`.", "stop."),
 ("m62 recovery rule: overwrites and discards dropped from the limit", A, "only when it deletes, overwrites or discards nothing", "only when it deletes nothing"),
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
name, f, old, new, *n = M[int(sys.argv[2])]
n = n[0] if n else 1
p = sys.argv[3] + "/" + f
s = open(p).read()
if s.count(old) != n:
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
