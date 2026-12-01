# Tasks

## 1. Preconditions

- [ ] 1.1 Verify Woody's approval record (option selected at 2026-11-30 6:20 PM AZ, relayed by Chief of Staff) is in `proposal.md` with where and when, and that the commit holding it is on the branch before any other task starts.
- [ ] 1.2 Re-check upstream on the day of apply: `npm view @fission-ai/openspec dist-tags.latest` is still 2.2.0 and its publish time is 2026-11-24T19:58:21.618Z, `engines.node` is `>=22.20.0`, and the CI install with `--before=2026-11-25T00:00:00Z` into an empty prefix prints `openspec --version` 2.2.0; save the output in `evidence/`. If anything moved, stop and report.

## 2. OpenSpec 2.2.0

- [ ] 2.1 Bump the pin to 2.2.0 and the cutoff to `2026-11-25T00:00:00Z` in `.github/workflows/ci.yml` and both `TEMPLATE_SOURCE.md` OpenSpec rows, run `openspec update` and `openspec init --scope project --tools agents --profile core` at 2.2.0 with a temporary `HOME`, commit the four new router files, and verify `git diff --stat` shows no change to the six `openspec-*` skills or `.openspec-target`, `check-openspec-pin.sh` passes with 3 records on 2.2.0, the self-tests pass, nothing appears under the real `~/.agents` or `~/.local/share/openspec`, and `rg -n "/openspec-|/opsx|slash command" .agents/skills/openspec .agents/skills/openspec-*/` finds nothing. Save the output in `evidence/`.

## 3. Router coverage

- [ ] 3.1 In `scripts/test-template-scripts.sh`, copy `openspec` into the stub reference and add the router, look-alike and hint cases of design.md decision 7 for `check-openspec-skills.sh`, the em-dash router and look-alike cases, and the pin-check router stamp and Sources row label cases. Run against the unchanged scripts, verify the new cases fail, save the output and counts in `evidence/3.1-failing-self-tests.txt`, and commit as `test(ci): ... (#52)`.
- [ ] 3.2 Implement design.md decisions 1 to 3 in `scripts/check-openspec-skills.sh`, `scripts/check-openspec-pin.sh` and `scripts/check-em-dash.sh`, change the `TEMPLATE_SOURCE.md` Sources row label and the CI paragraph, and update `AGENTS.md` (opening paragraph, section 1 router note, section 3 item 4, section 7). Verify every self-test passes, `check-openspec-skills.sh` with OpenSpec 2.2.0 reports 11 files match, and a scratch edit and a scratch delete of the router fail it.

## 4. Pin check: #49, #50, #51

- [ ] 4.1 In `scripts/test-template-scripts.sh`, add the #49, #50 and #51 cases of design.md decision 7 (including the read-only guards) and let `pin()` diff and clean `.github/actions`. Run against the unchanged script, verify the new cases fail, save the output in `evidence/4.1-failing-self-tests.txt`, and commit as `test(ci): ... (#52)`.
- [ ] 4.2 Implement design.md decisions 4 to 6 in `scripts/check-openspec-pin.sh` and its header, update the `TEMPLATE_SOURCE.md` CI paragraph, and verify every self-test passes and `check-openspec-pin.sh` passes on the repository.

## 5. Verification and archive

- [ ] 5.1 Run `openspec validate --all --strict` at 2.2.0, `scripts/test-template-scripts.sh`, every `scripts/check-*.sh` (the generated-skills check with OpenSpec 2.2.0), actionlint, gitleaks over the full history, `scripts/check-commits.sh` and `git diff --check`; verify all pass and save the output in `evidence/`.
- [ ] 5.2 Run a mutation pass on the new conditions in `check-openspec-pin.sh`, `check-openspec-skills.sh` and `check-em-dash.sh` (each mutant changes one condition) and verify every mutant fails at least one self-test; save the driver and results in `evidence/`, and add a failing-first test for any survivor before fixing it.
- [ ] 5.3 Run the Ponytail review on `git diff main...HEAD`, fix every must-fix finding, and save the review in `evidence/`.
- [ ] 5.4 With every other task checked and the pull request open with green `template-checks` and `project`, archive the change with `openspec archive update-template-openspec-2-2-0` (no `--yes`) as the last commit on the branch, verify `openspec validate --all --strict` passes after archive and the merged specs hold the modified requirements, and rerun the suite on that head.

## Workflow follow-up

- Open the pull request with `Closes #52`, `Closes #49`, `Closes #50`, `Closes #51`, full-SHA links to the change folder, "Workflow files changed: yes", the requirement and scenario to test map, the approval records and CI links.
- After the archive commit, ask Principal QA for the verdict (COMMENT review, first line `Independent QA by <reviewer>: ...`) on that head and verify `qa-gate` is green. If QA fix commits land after the archive, add them to the same branch, update the archived folder and merged specs in a further commit if the fixes change what they describe, and ask QA to re-review the new head.
