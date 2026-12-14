# Design

## Context

See proposal.md for why. Phase 1 (2026-12-14, scratch clone of `main` `b09474c`, isolated `HOME`) regenerated the skills at 2.4.1 and ran the full suite: every check passed, including `check-openspec-skills.sh` against real 2.4.1 ("11 generated file(s) match"), `openspec validate --all --strict` (8/8) and the pin check (3 records on 2.4.1), and the self-tests failed 214/215 on the one case that hard-codes 10 files. A staged Ponytail re-vendor at `5cc6136` passed 215/215 with `check-ponytail-pin.sh` on the new commit. OpenSpec's workflow schemas are unchanged between 2.3.0 and 2.4.1; its config schema only gains optional `presets` and a `store: {id, checkout}` form, which the template does not use. The checks compare whatever the pinned version generates and whatever SOURCE.md records, so no check logic needs to change.

## Goals / Non-Goals

**Goals:**
- The template pins 2.4.1 and commits exactly what 2.4.1 generates, and vendors Ponytail `5cc6136` byte for byte.
- `AGENTS.md` keeps the template's rules where the 2.4.1 skill text is looser (config edits, `recovery: agent` fixes), and the self-test fails if those rules disappear.
- Self-tests describe the 2.4.1 file set, including the new `references/project-config.md`.

**Non-Goals:**
- Presets, dedicated store checkouts, lifecycle actions, or a check that forbids them.
- Changing any check script's logic, Node.js, or vendoring the new upstream `ponytail-task-to-pr` skill.
- Proving that a live agent obeys `AGENTS.md` over the skill text; the self-test proves the rules are written, not followed.

## Decisions

1. **Cutoff `2026-12-13T00:00:00Z`.** The first whole UTC day boundary after the 2.4.1 publish (2026-12-12T21:06:54.590Z), in the past. Phase 1 showed it installs 2.4.1 and that a cutoff before the publish (2026-12-12T21:00:00Z) fails with `ETARGET`. Alternative, the next whole hour (22:00Z): equally valid; midnight admits at most 2 h 53 min more of later publishes, and phase 1 installed exactly the expected tree with it (66 packages, `skills` 1.9.1).
2. **Regenerate, never hand-edit.** `openspec update` then `openspec init --scope project --tools agents --profile core` at 2.4.1, from a wrapper that sets `HOME` and `XDG_*` to a scratch directory and `OPENSPEC_TELEMETRY=0`. `openspec/config.yaml` is left as is; phase 1 showed neither command touches it.
3. **AGENTS.md rules.** Two paragraphs in section 1, after the lifecycle paragraph, each saying it takes precedence over the generated skills (section 3 already ranks generated skills below `AGENTS.md`; saying it at the point of use keeps an agent reading the 2.4 skill text from treating it as the newer rule).
   - Config edits: show the user the exact wording and wait for approval of that wording, even for a clear request; the edit remains a configuration change under OpenSpec. This keeps the 2.3.0 `answers.md` rule ("Edit the file only after the user approves the wording") that 2.4.1 dropped.
   - `recovery: agent`: run the `fix` only when it deletes, overwrites or discards nothing; report the exact command and result; otherwise treat it as `recovery: user`. Examples of destructive fixes are named (`rm`, `git checkout --`, `git reset`, `git clean`, `--force`, replacing a file) so the limit is concrete.
   Alternative, edit the generated skills: not allowed (generated files are byte-checked and never hand-edited). Alternative, a CI check script for `AGENTS.md`: a new check and workflow step is more scope than needed when the self-test already runs on every CI run.
4. **Self-test for the rules.** A function in `scripts/test-template-scripts.sh` reads section 1 of an `AGENTS.md` (from `## 1.` to the next level-2 heading) and fails, naming the rule, unless it holds five fixed phrases: the exact-wording approval, the non-destructive limit, the report, the `recovery: user` fallback, and the precedence sentence, which must appear twice (once per rule). One case runs it on the repository's `AGENTS.md` (must pass); five cases run it on scratch copies with one phrase removed each (must fail and name the rule); one case moves the rules to a later section and one puts them under their own level-2 heading inside section 1 (both must fail). The copies are made with `awk`, which the self-test already uses, so no new tool is needed. This follows the existing pattern of self-test cases that check committed text (the release-management version cases). Fixed phrases mean a reword must update the test in the same change, which is the point. The level-2 heading case was added in task 4.2, when the first section-end rule (`## <number>.` only) let rules under an unnumbered heading pass.
5. **Self-test retargeting.** The match case expects 11 files. Two new cases delete and edit `references/project-config.md` and expect `missing` and `edited` annotations, the realistic drift when a derived repository bumps the pin without regenerating or hand-edits the guidance. Every new case is written first and shown to fail on the unchanged 2.3.0 tree.
6. **Ponytail.** Follow each SOURCE.md "How to update": diff upstream, check the diff against `AGENTS.md` precedence (the added review instruction asks for more boundary checks and does not conflict with sections 2 to 4; section 2 still applies the section 4 testing standard to the review), copy the files unchanged, update SOURCE.md. Only the review folder's "Upstream version" text names the upstream commit that changed its file (`c11c373`); `check-ponytail-pin.sh` reads only the last `` `v...` `` string on that line, so the added text stays outside its parse.
7. **Mutation driver.** Copy the 2.3.0 driver into `evidence/mutants.sh`, correct its header to name this change and its origin, keep every existing mutant, and add mutants m36 to m42 on `AGENTS.md`: one per phrase from decision 4 (the precedence sentence once per rule) and one that puts the rules under their own level-2 heading. Every mutant must be killed.
8. **Verification.** Full local suite with an isolated `HOME`, `check-openspec-skills.sh` against the real 2.4.1 CLI, the mutation pass, and the Ponytail review of `git diff main...HEAD`.

## Risks / Trade-offs

- [Agents follow the looser 2.4.1 text anyway] → `AGENTS.md` states both rules at the point of use and outranks generated skills (section 3); the self-test keeps the rules in place. Agent obedience itself is not testable here (non-goal).
- [Derived repositories reword section 1 and the self-test fails] → intended; the failure names the rule, and the fix is to keep the rule.
- [A `recovery: agent` fix that looks harmless but overwrites state] → the rule names overwriting and discarding, not only deleting, and gives examples; when unsure the agent stops (`recovery: user`).
- [Self-test count is hard-coded] → intentional, as in the 2.3.0 change.

## Migration Plan

One pull request. Rollback is a revert of the squash commit, which restores 2.3.0, its 10 files and Ponytail `ebd8654`; no state outside the repository changes.
