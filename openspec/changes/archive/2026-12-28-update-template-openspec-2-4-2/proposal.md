# Proposal: Update template OpenSpec pin to 2.4.2

## Why

The weekly freshness check on Mon Dec 28, 2026 found `@fission-ai/openspec` `2.4.2` on npm (published `2026-12-21T18:38:36.312Z`, MIT, `engines.node >=22.20.0`). This template is pinned to `2.4.1`.

`2.4.2` (upstream PR #2454, commit `328b4e8`) is not a version-only bump: it rewrites `.agents/skills/openspec-explore/SKILL.md` from 368 lines / 3,323 words down to 110 lines / 1,002 words and moves change-creation and project-recovery steps into two new reference files (`.agents/skills/openspec-explore/references/create-change.md` and `project-recovery.md`), raising the generated OpenSpec skill file count from 11 to 13. That requires updating `scripts/test-template-scripts.sh` and the template's OpenSpec specs alongside the version pin and `--before` cutoff.

## What changes

- Bump `@fission-ai/openspec` from `2.4.1` to `2.4.2` and advance the npm install cutoff from `--before=2026-12-13T00:00:00Z` to `--before=2026-12-22T00:00:00Z` in `.github/workflows/ci.yml` and both OpenSpec rows of `TEMPLATE_SOURCE.md`.
- Regenerate all 13 OpenSpec skill files under `.agents/skills/` with `openspec init --scope project --tools agents --profile core` at `2.4.2` (updating `openspec-explore/SKILL.md` and adding `openspec-explore/references/create-change.md` and `openspec-explore/references/project-recovery.md`; the other 10 generated files stay byte-identical).
- Update `scripts/test-template-scripts.sh`: change the expected generated file count from 11 to 13 and add missing/edited drift tests for `.agents/skills/openspec-explore/references/create-change.md` and `.agents/skills/openspec-explore/references/project-recovery.md`.
- Update OpenSpec specs (`agent-guidance`, `continuous-integration`, `supply-chain-security`) to record the `openspec-explore/references/` files and the `2.4.2` Node.js minimum note.
- Keep existing `AGENTS.md` section 1 safeguards unchanged: they already override `recovery: agent` (non-destructive, reported fixes only) and `openspec/config.yaml` wording approval across all OpenSpec-generated skills, and `openspec-explore/SKILL.md` still forbids writing application code or modifying `openspec/config.yaml` in Explore mode.

## Capabilities

### Modified Capabilities
- `agent-guidance`: record `openspec-explore/references/` (`create-change.md` and `project-recovery.md`) in the generated skills list.
- `continuous-integration`: cover `openspec-explore/references/` (`create-change.md` and `project-recovery.md`) in the generated-skill edited and missing scenarios.
- `supply-chain-security`: record the `2.4.2` `engines.node` minimum (`Node.js 22.20.0 or newer for 2.4.2`).

## Approval record

Typed by Woody in Chief of Staff's chat at 2026-12-28 8:26 AM AZ. Choice: "move forward with openspec too". Covers: bumping @fission-ai/openspec from 2.4.1 to 2.4.2 (--before=2026-12-22T00:00:00Z) in .github/workflows/ci.yml and TEMPLATE_SOURCE.md, regenerating the 13 OpenSpec skill files (rewritten openspec-explore/SKILL.md plus references/create-change.md and references/project-recovery.md), updating scripts/test-template-scripts.sh (count 11 -> 13 plus drift tests for the two new reference files) and OpenSpec spec deltas (agent-guidance, continuous-integration, supply-chain-security), keeping existing AGENTS.md section 1 safeguards unchanged, archiving the OpenSpec change in the PR, and squash-merging after Principal QA's SHIP verdict on the exact head commit with green CI. Not covered: weakening checks or safeguards, force-push, PATs/permission changes, or anything outside this OpenSpec 2.4.2 update.

## Traceability

- GitHub issue: https://github.com/OutcomefocusAi/repo-template/issues/66
- Notion Tasks row: none
