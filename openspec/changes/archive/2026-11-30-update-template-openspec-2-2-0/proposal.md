# Proposal: update-template-openspec-2-2-0

Tracking issue: [#52](https://github.com/OutcomefocusAi/repo-template/issues/52). Branch: `52-update-template-openspec-2-2-0`, from `main` `3e538bcf96e3b7cc80995bdf8a4ab308186d889b` (OpenSpec 2.1.1, Ponytail `ebd8654`). Folds in [#49](https://github.com/OutcomefocusAi/repo-template/issues/49), [#50](https://github.com/OutcomefocusAi/repo-template/issues/50) and [#51](https://github.com/OutcomefocusAi/repo-template/issues/51), the three follow-ups Principal QA found reviewing PR #48. Not docs-only and not covered by the standing OK for version-only bumps: OpenSpec 2.2.0 adds a generated skill outside the paths the checks cover (Gate 1, 2026-11-30), so the checks and `AGENTS.md` change too (see Approval).

## Approval

| What | Words or selected option text | How given, where and when |
| --- | --- | --- |
| Keep the template's OpenSpec and Ponytail current (the request behind this change) | Typed by Woody: "in reference to the template repo I set up I wanna make sure those always have the current version of ponytail and open spec so can you check GitHub once a week to see if they are current and if not get those updated so that template always stays current" | Typed in Woody's chat with Chief of Staff, 2026-11-03 8:46 AM AZ. Relayed by Chief of Staff to Principal Engineer on 2026-11-30 8:15 AM AZ as a drift finding from the weekly check (pinned 2.1.1, npm `latest` 2.2.0). A request to update, not approval of this proposal |
| Standing OK for version-only bumps (does not apply here) | Selected option: "Yes, standing OK for version-only bumps" on the card "Want a standing OK for the weekly template updates? When only the OpenSpec or Ponytail version changes, I'd apply it, Principal QA reviews it, and it merges after a SHIP verdict with no tap from you. Anything bigger still comes to you first." | Tapped by Woody in Principal Engineer's chat at 2026-11-09 8:34 PM AZ. Covers repo-template PRs that only change the OpenSpec or Ponytail versions. Gate 1 found 2.2.0 is not version-only, so the record below is what authorizes this change |
| Approve the proposal, apply, fixes and merge | Option selected by Woody: "Approve end to end: bump to 2.2.0, ship the router, widen the checks and docs with tests, fold in #49, #50, #51, and merge after QA SHIP and green CI" | Tapped by Woody in Chief of Staff's chat at 2026-11-30 6:20 PM AZ, relayed by Chief of Staff (the card's question text was not relayed). Covers: this change end to end (OpenSpec proposal approval, apply, fixes, and merge after Principal QA's `SHIP` on the exact head with green CI). Not covered: weakening checks, force-push, PATs, permission changes, anything outside this change |

## Why

npm `latest` for `@fission-ai/openspec` is 2.2.0 (published 2026-11-24T19:58:21Z, 12:58 PM AZ); the template pins 2.1.1. A plain pin bump passes CI but is not enough: 2.2.0 generates a new `openspec` router skill in `.agents/skills/openspec/` (`SKILL.md` plus a `references/` folder), and every check and rule that guards generated skills names only `.agents/skills/openspec-*/`. Gate 1 showed that an edited or deleted router passes CI. Separately, QA found three gaps in the OpenSpec install pin check (#49, #50, #51) that touch the same script and tests.

## What Changes

- **OpenSpec 2.2.0.** Bump the pin in `.github/workflows/ci.yml` and both `TEMPLATE_SOURCE.md` OpenSpec rows; move the `--before` cutoff in both places to `2026-11-25T00:00:00Z` (after the 2.2.0 publish, in the past). `engines.node` stays `>=22.20.0` and the dependency list is unchanged, so the Node note and Node pin stay. Regenerate the skills with `openspec update` and `openspec init --scope project --tools agents --profile core` at 2.2.0 (isolated `HOME`): the six `openspec-*` skills and `.openspec-target` are byte-identical, and four files are added: `.agents/skills/openspec/SKILL.md`, `references/answers.md`, `references/where-things-stand.md` and `references/without-skills.md`. Commit them.
- **Router covered like every generated skill.** `scripts/check-openspec-skills.sh` compares `.agents/skills/openspec/` as well as `.openspec-target` and `openspec-*/` (edited, missing, extra, untracked, mode and symlink drift), and its fix hint says a custom skill must not be named `openspec` or start with `openspec-`. `scripts/check-openspec-pin.sh` reads any `generatedBy` stamp in the router's `SKILL.md` as well. `scripts/check-em-dash.sh` skips `.agents/skills/openspec/**` as generated text (exactly that folder, nothing broader). `AGENTS.md` (opening paragraph, section 3 item 4, section 7) and the `TEMPLATE_SOURCE.md` Sources row name both paths, and `AGENTS.md` section 1 says the router may pick or chain the step skills but every step, stop and approval in section 1 still applies.
- **#49, npm config written with options.** The npm config write rule matches npm options before and after `config` or the abbreviations npm accepts for it (`c`, `con`, `conf`, `confi`; added in the QA fix round) (for example `npm config --location=user set`, `npm --global config set`, `npm c --location user set`) and before `set` (`npm --location=project set`), and also `pnpm config set`, which writes the same `.npmrc`.
- **#50, one OpenSpec install.** Every line that names `@fission-ai/openspec` (any letter case) in a scanned file must be the single anchored pinned install line: a second install by npm, npx, yarn or pnpm, versioned or not, or a second copy of the pinned line, fails.
- **#51, composite actions.** The pin check scans `.github/actions/**/action.yml` and `action.yaml` (dot-directories included, added in the QA fix round) as well as `.github/workflows/*.yml` and `*.yaml`, with every workflow rule (install shape, cutoff, `run: |` block, npm config through the environment or written).
- Every existing check keeps its strength; each new rule gets failing-first self-tests in `scripts/test-template-scripts.sh` and a mutation pass.
- Upstream sources: [OpenSpec v2.2.0 release](https://github.com/Fission-AI/OpenSpec/releases/tag/v2.2.0), [compare v2.1.1...v2.2.0](https://github.com/Fission-AI/OpenSpec/compare/v2.1.1...v2.2.0).

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `agent-guidance`: "Skills live in .agents/skills" covers the `openspec` router (present, unmodified, invoked by name) and says the router does not change the `AGENTS.md` workflow.
- `continuous-integration`: "Template checks always run" extends the em-dash, version-record and generated-skills scenarios to `.agents/skills/openspec/`.
- `supply-chain-security`: "Third-party tools are pinned and license-checked" records the 2.2.0 Node minimum, scans composite actions, matches npm config writes with options, and allows exactly one OpenSpec install.

## Impact

- `.github/workflows/ci.yml`: one line, the OpenSpec install (version and `--before`). The pull request edits a workflow file, so it runs its own `qa-gate` copy and its body says "Workflow files changed: yes".
- `scripts/check-openspec-pin.sh`, `scripts/check-openspec-skills.sh`, `scripts/check-em-dash.sh`, `scripts/test-template-scripts.sh`.
- `.agents/skills/openspec/**` (generated, new), `AGENTS.md`, `TEMPLATE_SOURCE.md`.
- `openspec/specs/agent-guidance/spec.md`, `continuous-integration/spec.md`, `supply-chain-security/spec.md`, at archive.
- No change to the six `openspec-*` skills, Ponytail, Node.js, other actions or binaries, rulesets or settings. No new dependency, account or spending.
- Risks: a derived repository that installs OpenSpec in two jobs, or mentions `@fission-ai/openspec` in a workflow comment, now fails the pin check (it then needs one install, or its own change); the router can chain skills, so `AGENTS.md` states that its gates still apply; derived repositories keep the old checks until they take the next template release.
- Out of scope: quoting or variable tricks that build the package name at run time (for example `"@fission-ai/"openspec` or `$PKG`), and `check-workflows.sh` coverage of composite actions; neither is in #49, #50 or #51.
