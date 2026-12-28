# Tasks: Update template OpenSpec pin to 2.4.2

## 1. Pin and cutoff updates
- [x] 1.1 Update `@fission-ai/openspec` pin to `2.4.2` and `--before=2026-12-22T00:00:00Z` in `.github/workflows/ci.yml`
- [x] 1.2 Update both OpenSpec rows in `TEMPLATE_SOURCE.md` to `2.4.2` and `--before=2026-12-22T00:00:00Z` and confirm no stale `2.4.1` references remain outside `openspec/changes/archive/`

## 2. Regenerate OpenSpec skills
- [x] 2.1 Regenerate `.agents/skills/` with `@fission-ai/openspec@2.4.2` (`openspec init --scope project --tools agents --profile core`) and verify 13 generated files (`openspec-explore/SKILL.md` rewritten, `openspec-explore/references/create-change.md` and `project-recovery.md` added, other 10 files unchanged)

## 3. Update self-tests
- [x] 3.1 Update expected generated file count from `11` to `13` in `scripts/test-template-scripts.sh`
- [x] 3.2 Add missing and edited drift tests for `.agents/skills/openspec-explore/references/create-change.md` and `.agents/skills/openspec-explore/references/project-recovery.md` in `scripts/test-template-scripts.sh`

## 4. Verify and archive
- [x] 4.1 Run full local verification suite (`openspec validate --all --strict`, `scripts/test-template-scripts.sh`, `check-em-dash.sh`, `check-openspec-pin.sh`, `check-openspec-skills.sh`, `check-ponytail-pin.sh`, `check-workflows.sh`, `actionlint`, `gitleaks`, `check-commits.sh`, `git diff --check`, and `scripts/slot.sh`) and save evidence under `evidence/`
- [x] 4.2 Archive `update-template-openspec-2-4-2` into `openspec/changes/archive/2026-12-28-update-template-openspec-2-4-2/`, syncing spec deltas into `openspec/specs/`, and re-run verification checks
