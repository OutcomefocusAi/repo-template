# Tasks

## 1. Preconditions and upstream audit

- [x] 1.1 Record the tapped Nov 9, 2026 standing approval in `proposal.md` and confirm `origin/main` includes PR #61 merge commit `f42921a86179f17dbb848a6743a3fa183430b870`.
- [x] 1.2 Verify upstream Ponytail `c01848810e995f356b91dfcf5d1d24fa8c5dda67` (`v5.4.0-4-gc018488`) diff against `5cc61361772831d090f2f4c37129580d3be692ff` has 0-byte diff on `skills/ponytail`, `skills/ponytail-review`, `skills/ponytail-audit`, and `LICENSE`, and save evidence in `evidence/1.2-upstream.txt`.

## 2. Re-vendor and verify

- [x] 2.1 Re-vendor `.agents/skills/ponytail`, `ponytail-review`, and `ponytail-audit` (`SKILL.md` and `LICENSE`) from `c01848810e995f356b91dfcf5d1d24fa8c5dda67` and update `TEMPLATE_SOURCE.md` and all three `SOURCE.md` files (pinned commit, `git describe --tags`, file link, SHA-256 hashes, vendored date `2026-12-21`).
- [x] 2.2 Run all local checks (`openspec validate --all --strict --no-interactive`, `scripts/test-template-scripts.sh`, `scripts/check-em-dash.sh`, `scripts/check-openspec-pin.sh`, `scripts/check-openspec-skills.sh`, `scripts/check-ponytail-pin.sh`, `scripts/check-workflows.sh`, `actionlint`, `gitleaks`, `scripts/check-commits.sh`, `git diff --check`, and `scripts/slot.sh`) and save evidence in `evidence/2.2-checks.txt`.

## 3. Archive

- [x] 3.1 Archive `update-template-ponytail-c018488` with `openspec archive update-template-ponytail-c018488 --skip-specs --yes` as the last commit in the implementation PR and re-verify `openspec validate --all --strict --no-interactive` and all local checks.
