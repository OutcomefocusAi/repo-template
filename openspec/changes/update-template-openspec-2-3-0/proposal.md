# Proposal: update-template-openspec-2-3-0

Tracking issue: [#55](https://github.com/OutcomefocusAi/repo-template/issues/55). Branch: `55-update-template-openspec-2-3-0`, from `main` `9e66c00e3a71147573385e01badc96b46e10cdeb` (OpenSpec 2.2.0, Ponytail `ebd8654`). Not docs-only and not covered by the standing OK for version-only bumps: OpenSpec 2.3.0 changes the instructions in the generated skills and removes one generated file (Gate 1, 2026-12-07), so tests and docs change too (see Approval).

## Approval

| What | Words or selected option text | How given, where and when |
| --- | --- | --- |
| Keep the template's OpenSpec and Ponytail current (the request behind this change) | Typed by Woody: "in reference to the template repo I set up I wanna make sure those always have the current version of ponytail and open spec so can you check GitHub once a week to see if they are current and if not get those updated so that template always stays current" | Typed in Woody's chat with Chief of Staff, 2026-11-03 8:46 AM AZ. Relayed by Chief of Staff to Principal Engineer on 2026-12-07 8:15 AM AZ as a drift finding from the weekly check (pinned 2.2.0, npm `latest` 2.3.0). A request to update, not approval of this proposal |
| Standing OK for version-only bumps (does not apply here) | Selected option: "Yes, standing OK for version-only bumps" on the card "Want a standing OK for the weekly template updates? When only the OpenSpec or Ponytail version changes, I'd apply it, Principal QA reviews it, and it merges after a SHIP verdict with no tap from you. Anything bigger still comes to you first." | Tapped by Woody in Principal Engineer's chat at 2026-11-09 8:34 PM AZ. Covers repo-template PRs that only change the OpenSpec or Ponytail versions. Gate 1 found 2.3.0 is not version-only, so the record below is what authorizes this change. The 2026-11-30 6:20 PM AZ approval covered 2.2.0 only |
| Approve the proposal, apply and merge | Option selected by Woody: "Approve end to end: bump to 2.3.0, commit the regenerated skills, update tests and docs to match, leave lifecycle hooks unused, and merge after QA SHIP and green CI", on the card "OpenSpec 2.3.0 changes how the template's agent skills behave (new lifecycle hooks, stricter missing-skill routing), so it isn't a version-only bump. How should I handle it?" | Tapped by Woody in Chief of Staff chat at Tue Dec 8, 2026 11:14 AM AZ, relayed by Chief of Staff. Covers: the OpenSpec change, issue, branch, PR, pin and cutoff bump, regenerated skills, test and doc retargeting to the 10-file set and the new instructions, and merge by CoS after QA SHIP and green CI on the exact head. Not covered: lifecycle actions in `openspec/config.yaml`, Ponytail changes, any other scope, and merging by us |

## Why

npm `latest` for `@fission-ai/openspec` is 2.3.0 (published 2026-12-02T23:50:10Z, 4:50 PM AZ); the template pins 2.2.0. A plain pin bump is not enough: the 2.3.0 skills give agents new instructions (lifecycle action steps in propose, explore, apply and archive; the router stops at a missing skill instead of following `references/without-skills.md`; update-change hands off to the archive workflow), and 2.3.0 no longer generates `.agents/skills/openspec/references/without-skills.md`. With only the pin and skills changed, two self-tests fail because they still expect 11 generated files and delete `without-skills.md`.

## What Changes

- **OpenSpec 2.3.0.** Bump the pin in `.github/workflows/ci.yml` and both `TEMPLATE_SOURCE.md` OpenSpec rows; move the `--before` cutoff in both places to `2026-12-03T00:00:00Z` (after the 2.3.0 publish, in the past). `engines.node` stays `>=22.20.0`, so the Node note and Node pin stay. OpenSpec's own dependencies move only `skills` (1.8.1 to 1.9.0) and `cross-spawn` (7.0.6 to 7.1.2), both resolved under the cutoff.
- **Regenerated skills.** Run `openspec update` and `openspec init --scope project --tools agents --profile core` at 2.3.0 with an isolated `HOME`, and commit the result: the six `openspec-*` skills, the router `SKILL.md` and `references/answers.md` change, `references/where-things-stand.md` and `.openspec-target` stay the same, and `references/without-skills.md` is deleted (10 generated files, was 11). Generated files are never hand-edited.
- **Self-tests retargeted.** `scripts/test-template-scripts.sh` expects 10 generated files, its deleted-router-reference case deletes `references/where-things-stand.md`, and a new case proves a leftover 2.2.0 `references/without-skills.md` fails the generated-skills check as an extra file. The checks themselves do not change and none gets weaker.
- **Docs retargeted.** `AGENTS.md` section 1 says the 2.3 router stops at a workflow step whose skill is not installed, and that the skills' lifecycle steps are skipped because this template configures no lifecycle actions; adding them is a configuration change that needs its own OpenSpec change, and an action never overrides a step, stop or approval. `TEMPLATE_SOURCE.md` and the `check-openspec-pin.sh` header say 2.1.x to 2.3.x write no `generatedBy` stamp.
- **Lifecycle hooks stay unused.** `openspec/config.yaml` is not edited and defines no `lifecycle` key.
- Upstream sources: [OpenSpec v2.3.0 release](https://github.com/Fission-AI/OpenSpec/releases/tag/v2.3.0), [compare v2.2.0...v2.3.0](https://github.com/Fission-AI/OpenSpec/compare/v2.2.0...v2.3.0).

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `agent-guidance`: "Skills live in .agents/skills" names the 2.1.x to 2.3.x stamp rule, and adds scenarios for the router stopping at a missing skill and for lifecycle actions staying unconfigured.
- `continuous-integration`: "Template checks always run" names 2.1.x to 2.3.x for unstamped skills and counts a file an earlier pinned version generated (such as 2.2.0's `references/without-skills.md`) as extra.
- `supply-chain-security`: "Third-party tools are pinned and license-checked" records the 2.3.0 Node minimum.

## Impact

- `.github/workflows/ci.yml`: one line, the OpenSpec install (version and `--before`). The pull request edits a workflow file, so it runs its own `qa-gate` copy and its body says "Workflow files changed: yes".
- `.agents/skills/openspec/**` and `.agents/skills/openspec-*/SKILL.md` (generated), `scripts/test-template-scripts.sh`, `AGENTS.md`, `TEMPLATE_SOURCE.md`, the header comment of `scripts/check-openspec-pin.sh`.
- `openspec/specs/agent-guidance/spec.md`, `continuous-integration/spec.md`, `supply-chain-security/spec.md`, at archive.
- No change to check logic, `openspec/config.yaml`, Ponytail (`ebd8654`), Node.js, other actions or binaries, rulesets or settings. No new dependency, account or spending.
- Risks: agents in this template and in repositories created from it follow the new skill text once they take this release (lifecycle steps are skipped without config; the router stops instead of improvising a missing step); derived repositories that add lifecycle actions get agent-run steps, which `AGENTS.md` keeps below its own steps and approvals.
- Out of scope: adding lifecycle actions, a CI check that forbids them, and the residuals tracked in #54.
