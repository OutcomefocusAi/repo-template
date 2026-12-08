# Tasks

## 1. Preconditions

- [x] 1.1 Verify Woody's approval record (option selected at 2026-12-08 11:14 AM AZ, relayed by Chief of Staff) is in `proposal.md` with where and when, and that the commit holding it is on the branch before any other task starts.
- [x] 1.2 Re-check upstream on the day of apply: `npm view @fission-ai/openspec dist-tags.latest` is still 2.3.0, its publish time is 2026-12-02T23:50:10.174Z, `engines.node` is `>=22.20.0`, and the CI install with `--before=2026-12-03T00:00:00Z` into an empty prefix prints `openspec --version` 2.3.0 and `openspec lifecycle actions` reports none on the template; save the output in `evidence/`. If anything moved, stop and report.

## 2. Self-tests first

- [x] 2.1 In `scripts/test-template-scripts.sh`, expect 10 generated files, move the deleted-router-reference case to `references/where-things-stand.md`, and add the leftover `references/without-skills.md` case of design.md decision 3. Run against the unchanged 2.2.0 tree, verify the count and leftover cases fail, save the output in `evidence/2.1-failing-self-tests.txt`, and commit as `test(ci): ... (#55)`.

## 3. OpenSpec 2.3.0

- [x] 3.1 Bump the pin to 2.3.0 and the cutoff to `2026-12-03T00:00:00Z` in `.github/workflows/ci.yml` and both `TEMPLATE_SOURCE.md` OpenSpec rows, run `openspec update` and `openspec init --scope project --tools agents --profile core` at 2.3.0 with a temporary `HOME`, commit the regenerated skills (`without-skills.md` deleted), and verify `check-openspec-pin.sh` passes with 3 records on 2.3.0, `check-openspec-skills.sh` with real 2.3.0 reports 10 files match, every self-test passes, `openspec/config.yaml` is unchanged, and nothing appears under the real `~/.agents` or `~/.local/share/openspec`. Save the output in `evidence/`.
- [x] 3.2 Update `AGENTS.md` section 1 (missing-skill stop, lifecycle steps skipped, adding actions needs its own OpenSpec change), the `TEMPLATE_SOURCE.md` stamp note and the `check-openspec-pin.sh` header to 2.1.x to 2.3.x, and verify with `rg -n "without-skills|11 generated|2\.1\.x and 2\.2\.x"` outside `openspec/changes/archive/` finding only the new self-test, plus the em-dash check.

## 4. Verification and archive

- [ ] 4.1 Run `openspec validate --all --strict` at 2.3.0, `scripts/test-template-scripts.sh`, every `scripts/check-*.sh` (the generated-skills check with OpenSpec 2.3.0), actionlint, gitleaks over the full history, `scripts/check-commits.sh` and `git diff --check`; verify all pass and save the output in `evidence/`.
- [ ] 4.2 Copy the mutation driver from the archived 2.2.0 change into `evidence/mutants.sh`, run it, and verify every mutant is killed; save the result in `evidence/`.
- [ ] 4.3 Run the Ponytail review on `git diff main...HEAD`, fix every must-fix finding, and save the review in `evidence/`.
- [ ] 4.4 With every other task checked and the pull request open with green `template-checks` and `project`, archive the change with `openspec archive update-template-openspec-2-3-0` (no `--yes`) as the last commit on the branch, verify `openspec validate --all --strict` passes after archive and the merged specs hold the modified requirements, and rerun the suite on that head.

## Workflow follow-up

- Open the pull request with `Closes #55`, full-SHA links to the change folder, "Workflow files changed: yes", the requirement and scenario to test map, the approval records and CI links.
- After the archive commit, ask Principal QA for the verdict (COMMENT review, first line `Independent QA by <reviewer>: ...`) on that head and verify `qa-gate` is green after a `SHIP`. If QA fix commits land after the archive, add them to the same branch, update the archived folder and merged specs in a further commit if the fixes change what they describe, and ask QA to re-review the new head. Chief of Staff merges after `SHIP` and green CI on the exact head.
