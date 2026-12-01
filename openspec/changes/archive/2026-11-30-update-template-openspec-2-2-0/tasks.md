# Tasks

## 1. Preconditions

- [x] 1.1 Verify Woody's approval record (option selected at 2026-11-30 6:20 PM AZ, relayed by Chief of Staff) is in `proposal.md` with where and when, and that the commit holding it is on the branch before any other task starts.
- [x] 1.2 Re-check upstream on the day of apply: `npm view @fission-ai/openspec dist-tags.latest` is still 2.2.0 and its publish time is 2026-11-24T19:58:21.618Z, `engines.node` is `>=22.20.0`, and the CI install with `--before=2026-11-25T00:00:00Z` into an empty prefix prints `openspec --version` 2.2.0; save the output in `evidence/`. If anything moved, stop and report.

## 2. OpenSpec 2.2.0

- [x] 2.1 Bump the pin to 2.2.0 and the cutoff to `2026-11-25T00:00:00Z` in `.github/workflows/ci.yml` and both `TEMPLATE_SOURCE.md` OpenSpec rows, run `openspec update` and `openspec init --scope project --tools agents --profile core` at 2.2.0 with a temporary `HOME`, commit the four new router files, and verify `git diff --stat` shows no change to the six `openspec-*` skills or `.openspec-target`, `check-openspec-pin.sh` passes with 3 records on 2.2.0, the self-tests pass, nothing appears under the real `~/.agents` or `~/.local/share/openspec`, and `rg -n "/openspec-|/opsx|slash command" .agents/skills/openspec .agents/skills/openspec-*/` finds nothing. Save the output in `evidence/`.

## 3. Router coverage

- [x] 3.1 In `scripts/test-template-scripts.sh`, copy `openspec` into the stub reference and add the router, look-alike and hint cases of design.md decision 7 for `check-openspec-skills.sh`, the em-dash router and look-alike cases, and the pin-check router stamp and Sources row label cases. Run against the unchanged scripts, verify the new cases fail, save the output and counts in `evidence/3.1-failing-self-tests.txt`, and commit as `test(ci): ... (#52)`.
- [x] 3.2 Implement design.md decisions 1 to 3 in `scripts/check-openspec-skills.sh`, `scripts/check-openspec-pin.sh` and `scripts/check-em-dash.sh`, change the `TEMPLATE_SOURCE.md` Sources row label and the CI paragraph, and update `AGENTS.md` (opening paragraph, section 1 router note, section 3 item 4, section 7). Verify every self-test passes, `check-openspec-skills.sh` with OpenSpec 2.2.0 reports 11 files match, and a scratch edit and a scratch delete of the router fail it.

## 4. Pin check: #49, #50, #51

- [x] 4.1 In `scripts/test-template-scripts.sh`, add the #49, #50 and #51 cases of design.md decision 7 (including the read-only guards) and let `pin()` diff and clean `.github/actions`. Run against the unchanged script, verify the new cases fail, save the output in `evidence/4.1-failing-self-tests.txt`, and commit as `test(ci): ... (#52)`.
- [x] 4.2 Implement design.md decisions 4 to 6 in `scripts/check-openspec-pin.sh` and its header, update the `TEMPLATE_SOURCE.md` CI paragraph, and verify every self-test passes and `check-openspec-pin.sh` passes on the repository.

## 5. Verification and archive

- [x] 5.1 Run `openspec validate --all --strict` at 2.2.0, `scripts/test-template-scripts.sh`, every `scripts/check-*.sh` (the generated-skills check with OpenSpec 2.2.0), actionlint, gitleaks over the full history, `scripts/check-commits.sh` and `git diff --check`; verify all pass and save the output in `evidence/`.
- [x] 5.2 Run a mutation pass on the new conditions in `check-openspec-pin.sh`, `check-openspec-skills.sh` and `check-em-dash.sh` (each mutant changes one condition) and verify every mutant fails at least one self-test; save the driver and results in `evidence/`, and add a failing-first test for any survivor before fixing it.
- [x] 5.3 Run the Ponytail review on `git diff main...HEAD`, fix every must-fix finding, and save the review in `evidence/`.
- [x] 5.4 With every other task checked and the pull request open with green `template-checks` and `project`, archive the change with `openspec archive update-template-openspec-2-2-0` (no `--yes`) as the last commit on the branch, verify `openspec validate --all --strict` passes after archive and the merged specs hold the modified requirements, and rerun the suite on that head.

## 6. QA fix round (PR #53, SHIP-WITH-FIXES at 7bcad53)

- [x] 6.1 Add failing-first self-tests for D1 (`npm conf set`, `npm con --location=user set`, `npm confi -g set`) and D2 (a composite action under `.github/actions/.setup/`), plus guards for `npm -g set`, `NPM CONFIG SET` and `npm set-script`; verify the four D1 and D2 cases fail on the unchanged script, check the aliases against real npm, save `evidence/6.1-failing-self-tests.txt`, and commit as `test(ci): ... (#52)`.
- [x] 6.2 Add `c|con|conf|confi|config` to both config-write alternatives and `dotglob` to `check-openspec-pin.sh`, update its header and the `TEMPLATE_SOURCE.md` CI paragraph, and verify every self-test passes.
- [x] 6.3 Extend `evidence/mutants.sh` for the new logic and rerun it; add a guard test, failing on the mutant first, for any survivor (m35: `npm --prefix ./tools set-script`), rerun, and verify every mutant is killed; save `evidence/6.3-mutation-pass-1.txt`, `6.3-m35-guard.txt` and `6.3-mutation-pass-2.txt`.
- [x] 6.4 Rerun the full local suite with a temporary `HOME` and save `evidence/6.4-local-suite.txt`; update the archived spec deltas, design, proposal and the merged `openspec/specs/supply-chain-security/spec.md` to name the abbreviations and dot-directories, and keep `openspec validate --all --strict` passing.

## Workflow follow-up

- Open the pull request with `Closes #52`, `Closes #49`, `Closes #50`, `Closes #51`, full-SHA links to the change folder, "Workflow files changed: yes", the requirement and scenario to test map, the approval records and CI links.
- After the archive commit, ask Principal QA for the verdict (COMMENT review, first line `Independent QA by <reviewer>: ...`) on that head and verify `qa-gate` is green. If QA fix commits land after the archive, add them to the same branch, update the archived folder and merged specs in a further commit if the fixes change what they describe, and ask QA to re-review the new head.
