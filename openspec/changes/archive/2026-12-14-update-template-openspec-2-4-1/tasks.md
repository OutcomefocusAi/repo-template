# Tasks

## 1. Preconditions

- [x] 1.1 Verify Woody's approval record (the option "Approve both with today's safeguards, merge after QA passes" that he tapped on the card shown in his Chief of Staff chat at 8:39 AM AZ on 2026-12-14, relayed by Chief of Staff at 9:35 AM AZ) is in `proposal.md` with how, where and when it was given, and that the commit holding it is on the branch before any other task starts.
- [x] 1.2 Re-check upstream on the day of apply: `npm view @fission-ai/openspec dist-tags.latest` is still 2.4.1, its publish time is 2026-12-12T21:06:54.590Z, `engines.node` is `>=22.20.0`, license MIT, the CI install with `--before=2026-12-13T00:00:00Z` into an empty prefix prints `openspec --version` 2.4.1, and Ponytail `5cc61361772831d090f2f4c37129580d3be692ff` describes as `v5.4.0-3-g5cc6136` with only `skills/ponytail-review/SKILL.md` changed among the vendored paths since `ebd8654`; save the output in `evidence/`. If anything moved, stop and report.

## 2. Self-tests first

- [x] 2.1 In `scripts/test-template-scripts.sh`, expect 11 generated files, add the deleted and edited `references/project-config.md` cases (design.md decision 5) and the `AGENTS.md` rule cases (decision 4). Run against the unchanged 2.3.0 tree, verify the count, `project-config.md` and repository `AGENTS.md` rule cases fail while the scratch-copy cases behave as specified, save the output in `evidence/2.1-failing-self-tests.txt`, and commit as `test(ci): ... (#60)`.

## 3. Apply

- [x] 3.1 Bump the pin to 2.4.1 and the cutoff to `2026-12-13T00:00:00Z` in `.github/workflows/ci.yml` and both `TEMPLATE_SOURCE.md` OpenSpec rows, run `openspec update` and `openspec init --scope project --tools agents --profile core` at 2.4.1 with a temporary `HOME`, commit the regenerated skills (`references/project-config.md` added), and verify `check-openspec-pin.sh` passes with 3 records on 2.4.1, `check-openspec-skills.sh` with real 2.4.1 reports 11 files match, `openspec/config.yaml` is unchanged, and nothing appears under the real `~/.agents` or `~/.local/share/openspec`. Save the output in `evidence/`.
- [x] 3.2 Re-vendor Ponytail at `5cc61361772831d090f2f4c37129580d3be692ff` as each SOURCE.md "How to update" says: copy the three SKILL.md files and LICENSE unchanged from upstream, update the three SOURCE.md files and the `TEMPLATE_SOURCE.md` Ponytail row, and verify the SHA-256 values against upstream, `check-ponytail-pin.sh` on 3 skills at `5cc6136`, and that the upstream diff does not conflict with `AGENTS.md` precedence. Save the output in `evidence/`.
- [x] 3.3 Add the two `AGENTS.md` section 1 rules (design.md decision 3), set the `TEMPLATE_SOURCE.md` stamp note and the `check-openspec-pin.sh` header to 2.1.x to 2.4.x, and verify every self-test passes (215 plus the new cases), the em-dash check passes, and `rg -n "2\.1\.x to 2\.3\.x|10 generated"` outside `openspec/specs/` (merged from the spec deltas at archive, task 4.4), `openspec/changes/archive/` and this change finds nothing.

## 4. Verification and archive

- [x] 4.1 Run `openspec validate --all --strict` at 2.4.1, `scripts/test-template-scripts.sh`, every `scripts/check-*.sh` (the generated-skills check with OpenSpec 2.4.1), actionlint, gitleaks over the full history, `scripts/check-commits.sh` and `git diff --check`; verify all pass and save the output in `evidence/`.
- [x] 4.2 Copy the mutation driver from the archived 2.3.0 change into `evidence/mutants.sh`, correct its header and add the mutants of design.md decision 7, run it on the branch head, and verify every mutant is killed; save the result in `evidence/`.
- [x] 4.3 Run the Ponytail review (now at `5cc6136`) on `git diff main...HEAD`, fix every must-fix finding, and save the review in `evidence/`.
- [x] 4.4 With every other task checked and the pull request open with green `template-checks` and `project`, archive the change with `openspec archive update-template-openspec-2-4-1` (no `--yes`) as the last commit on the branch, verify `openspec validate --all --strict` passes after archive and the merged specs hold the modified requirements, and rerun the suite on that head.

## 5. QA fixes (PR #61, review of `f1fe94a`: SHIP-WITH-FIXES)

- [x] 5.1 D1: re-record the approval in `proposal.md` as the option Woody tapped ("Approve both with today's safeguards, merge after QA passes", card shown in his Chief of Staff chat at 8:39 AM AZ, relayed at 9:35 AM AZ), keeping Covers and Not covered, and correct the pull request description and issue #60 the same way (AGENTS.md sections 1 and 3).
- [x] 5.2 D2: make the `AGENTS.md` section 1 rule guard fail when "must" becomes "may", when a scope word or example is dropped ("Not here", "adding or changing", "(or `config.yml`)", "or the agent cannot tell", the destructive examples) and when text follows a rule's precedence sentence; write the failing cases first (225/242), then tighten the phrases (243/243), add QA's 13 mutants and 7 more to `evidence/mutants.sh` (m43 to m62), rerun the full self-tests and the full mutation suite on the new head, and update design.md decisions 4 and 7 and the rule-removed scenario in the delta and the merged spec.

## Workflow follow-up

- Open the pull request with `Closes #60`, full-SHA links to the change folder, "Workflow files changed: yes", the requirement and scenario to test map, the approval records and CI links.
- After the archive commit, ask Principal QA for the verdict (COMMENT review, first line `Independent QA by <reviewer>: ...`) on that head and verify `qa-gate` is green after a `SHIP`. If QA fix commits land after the archive, add them to the same branch, update the archived folder and merged specs in a further commit if the fixes change what they describe, and ask QA to re-review the new head. Chief of Staff merges after `SHIP` and green CI on the exact head.
