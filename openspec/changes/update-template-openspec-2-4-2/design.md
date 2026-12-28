# Design: Update template OpenSpec pin to 2.4.2

## Context

`@fission-ai/openspec@2.4.2` (published `2026-12-21T18:38:36.312Z`, MIT, `engines.node: ">=22.20.0"`) rewrites `.agents/skills/openspec-explore/SKILL.md` and splits two conditional flows into new reference files under `.agents/skills/openspec-explore/references/`:

- `create-change.md` (10 lines, 206 words): change creation, lifecycle actions, symlink boundary check inside `changeRoot`, and artifact skipping/blocking rules.
- `project-recovery.md` (11 lines, 231 words): `recovery: agent` / `recovery: user` handling, declared-store error handling, and auto-selected vs explicit OpenSpec request handling when no root exists.

The remaining 10 generated files (`.openspec-target`, the `openspec` router and its 3 reference files, and the other 5 workflow skills) are byte-identical to `2.4.1`.

## Decisions

1. **Install cutoff `2026-12-22T00:00:00Z`:** `2.4.2` was published at `2026-12-21T18:38:36.312Z`. Choosing the next UTC midnight (`2026-12-22T00:00:00Z`) is strictly in the past, matches the repo's convention from `2.4.1` (`2026-12-13T00:00:00Z`), and passes `scripts/check-openspec-pin.sh`.
2. **No new `AGENTS.md` rules:** `openspec-explore/references/project-recovery.md` repeats the `2.4.x` `recovery: agent` instruction, and `openspec-explore/SKILL.md` explicitly forbids writing application code or modifying `openspec/config.yaml` even through a lifecycle action. `AGENTS.md` section 1 already states that our non-destructive `recovery: agent` rule and `openspec/config.yaml` exact-wording approval rule take precedence over all generated skills, so `AGENTS.md` stays unchanged.
3. **Self-test updates in `scripts/test-template-scripts.sh`:** Update the matched count assertion from `11` to `13` and add four drift tests (missing and edited for both `create-change.md` and `project-recovery.md`), matching the `project-config.md` tests added in #60.
4. **Archive inside the PR:** Per `AGENTS.md` section 1 step 7, archive `update-template-openspec-2-4-2` into `openspec/changes/archive/2026-12-28-update-template-openspec-2-4-2/` (merging the three spec deltas into `openspec/specs/`) as the final commit on the implementation branch before Principal QA review.

## Risks and mitigations

- **Workflow file edit:** `.github/workflows/ci.yml` changes one line (version and `--before` cutoff). Mitigated by running `actionlint`, `scripts/check-workflows.sh`, `scripts/check-openspec-pin.sh`, and full GitHub Actions CI on the PR head, and flagging `Workflow files changed: yes` in the PR body.
- **Unmodified generated skills:** Regenerated strictly via `openspec init --scope project --tools agents --profile core` at `2.4.2` and verified with `scripts/check-openspec-skills.sh`.
