# Proposal: update-template-openspec-2-4-1

Tracking issue: [#60](https://github.com/OutcomefocusAi/repo-template/issues/60). Branch: `60-update-template-openspec-2-4-1`, from `main` `b09474cc9924ac27c97f6efc3b3667a21e22b3f9` (OpenSpec 2.3.0, Ponytail `ebd8654`). Not docs-only and not covered by the standing OK for version-only bumps: phase 1 (2026-12-14) found that neither OpenSpec 2.4.1 nor Ponytail `5cc6136` is version-only, so tests, docs and agent rules change too (see Approval).

## Approval

| What | Words or selected option text | How given, where and when |
| --- | --- | --- |
| Keep the template's OpenSpec and Ponytail current (the request behind this change) | Typed by Woody: "in reference to the template repo I set up I wanna make sure those always have the current version of ponytail and open spec so can you check GitHub once a week to see if they are current and if not get those updated so that template always stays current" | Typed in Woody's chat with Chief of Staff, 2026-11-03 8:46 AM AZ (recorded in the 2.3.0 change). A request to update, not approval of this proposal |
| Standing OK for version-only bumps (does not apply here) | Selected option: "Yes, standing OK for version-only bumps" | Tapped by Woody in Principal Engineer's chat at 2026-11-09 8:34 PM AZ. Phase 1 (2026-12-14) found both updates are not version-only, so the record below is what authorizes this change |
| Approve the proposal, apply and merge | Selected option: "Approve both with today's safeguards, merge after QA passes" | Tapped by Woody in Chief of Staff's chat, card shown at 8:39 AM AZ on Mon Dec 14, 2026 and relayed by Chief of Staff to Principal Engineer at 9:35 AM AZ (the tap time is not recorded). Card: "How should we handle the repo-template update (OpenSpec 2.4.1 and Ponytail 5cc6136)?". Choice: "Approve both with today's safeguards, merge after QA passes". Covers: this full OpenSpec change, from proposal through apply, fixes, pull request and the QA hand-off; merge by Chief of Staff after QA `SHIP` and green CI. Not covered: weakening any check, force-push, amend or rebase of pushed commits, PATs or permission changes, anything outside this update, and merging by Principal Engineer |

Correction (2026-12-14, after Principal QA reviewed PR #61 at `f1fe94a`): this row first recorded a long sentence as "Woody's words", typed at 9:35 AM AZ. That was wrong. Woody typed nothing between the card and the relay; he tapped the option above. The long sentence ("Approve the repo-template update end to end: OpenSpec 2.4.1 plus Ponytail 5cc6136, ...") was option text that Principal Engineer proposed in its message to Chief of Staff at 8:39 AM AZ and Chief of Staff relayed, so it is not his wording and is not quoted as his. Principal QA confirmed the card, its time and the chosen option in Woody's chat with Chief of Staff (QA report `QA-REPORT-2026-12-14-repo-template-pr61.md`). Covers and Not covered are unchanged.

## Why

npm `latest` for `@fission-ai/openspec` is 2.4.1 (published 2026-12-12T21:06:54.590Z, 2:06 PM AZ) and Ponytail `main` is at `5cc61361772831d090f2f4c37129580d3be692ff` (`v5.4.0-3-g5cc6136`); the template pins 2.3.0 and `ebd8654`. Neither is a plain pin bump. The 2.4.1 skills give agents new instructions, including two that loosen rules this template relies on: the new router reference `references/project-config.md` says a clear request to change `openspec/config.yaml` "needs no further approval" (2.3.0 said to edit it only after the user approves the wording), and every workflow skill now tells agents to run the `fix` of an OpenSpec JSON error marked `recovery: agent` and retry, with no limit on what that fix may do. 2.4.1 also generates an 11th file, so the self-test that expects 10 fails. Ponytail's review skill gains one instruction.

## What Changes

- **OpenSpec 2.4.1.** Bump the pin in `.github/workflows/ci.yml` and both `TEMPLATE_SOURCE.md` OpenSpec rows; move the `--before` cutoff in both places to `2026-12-13T00:00:00Z` (after the 2.4.1 publish, in the past). `engines.node` stays `>=22.20.0`. OpenSpec's own dependencies move only `skills` (1.9.0 to 1.9.1), resolved under the cutoff.
- **Regenerated skills.** Run `openspec update` and `openspec init --scope project --tools agents --profile core` at 2.4.1 with an isolated `HOME`, and commit the result: the six `openspec-*` skills, the router `SKILL.md` and `references/answers.md` change, `references/project-config.md` is new, `references/where-things-stand.md` and `.openspec-target` stay the same (11 generated files, was 10). Generated files are never hand-edited.
- **AGENTS.md rules that outrank the 2.4 skill text** (section 1, ranked above generated skills by section 3):
  - Before editing `openspec/config.yaml` (or `config.yml`), an agent shows the user the exact wording and waits for the user's approval of that wording, even when the request was clear and even though `references/project-config.md` says otherwise.
  - An agent acts on a `recovery: agent` fix only when it deletes, overwrites or discards nothing, and reports to the user the exact command it ran and its result. A fix that would delete, overwrite or discard anything is treated as `recovery: user`: stop and show the user the error and its `fix`.
- **Self-tests.** `scripts/test-template-scripts.sh` expects 11 generated files, adds cases for a deleted and an edited `references/project-config.md`, and adds cases that fail when section 1 of `AGENTS.md` loses either rule above. No check gets weaker.
- **Ponytail `5cc6136`.** Re-vendor `ponytail-review/SKILL.md` (one added instruction: at every limit, try the values just below and above it, and check each result against the rule the code itself follows); `ponytail/SKILL.md`, `ponytail-audit/SKILL.md` and `LICENSE` are byte-identical upstream. Update the three `SOURCE.md` files (commit, link, `v5.4.0-3-g5cc6136`, date, the review `SKILL.md` SHA-256) and the `TEMPLATE_SOURCE.md` Ponytail row.
- **Docs and specs.** `TEMPLATE_SOURCE.md` and the `check-openspec-pin.sh` header say 2.1.x to 2.4.x write no `generatedBy` stamp; the spec text that names 2.3.x, the 2.3.x reference set or the 2.3.0 Node note is updated; the agent-guidance Ponytail scenario that assumes a re-vendor changes no vendored file gains a counterpart for a re-vendor that does.
- **Mutation driver.** The copy in this change's `evidence/` names this change in its header (the 2.3.0 copy still named the 2.2.0 change) and adds mutants that drop each new `AGENTS.md` rule.
- **Unchanged:** `openspec/config.yaml` (no `presets`, no store, no `lifecycle`), every check script's logic, Node.js, other actions and binaries.
- Upstream sources: [OpenSpec v2.4.0](https://github.com/Fission-AI/OpenSpec/releases/tag/v2.4.0), [v2.4.1](https://github.com/Fission-AI/OpenSpec/releases/tag/v2.4.1), [compare v2.3.0...v2.4.1](https://github.com/Fission-AI/OpenSpec/compare/v2.3.0...v2.4.1), [Ponytail compare ebd8654...5cc6136](https://github.com/DietrichGebert/ponytail/compare/ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10...5cc61361772831d090f2f4c37129580d3be692ff).

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `agent-guidance`: "Ponytail skills are vendored at a pinned commit" adds a scenario for a re-vendor that changes a vendored file; "Skills live in .agents/skills" lists the 2.4.x router references, extends the stamp rule to 2.4.x, and adds scenarios for the config-edit approval rule and the non-destructive `recovery: agent` rule in `AGENTS.md`, each enforced by the template self-test.
- `continuous-integration`: "Template checks always run" names 2.1.x to 2.4.x for unstamped skills and counts a missing or edited `references/project-config.md` as drift.
- `supply-chain-security`: "Third-party tools are pinned and license-checked" records the 2.4.1 Node minimum.

## Impact

- `.github/workflows/ci.yml`: one line, the OpenSpec install (version and `--before`). The pull request edits a workflow file, so it runs its own `qa-gate` copy and its body says "Workflow files changed: yes".
- `.agents/skills/openspec/**` and `.agents/skills/openspec-*/SKILL.md` (generated), `.agents/skills/ponytail-review/SKILL.md` (vendored), `.agents/skills/ponytail*/SOURCE.md`, `scripts/test-template-scripts.sh`, `AGENTS.md`, `TEMPLATE_SOURCE.md`, the header comment of `scripts/check-openspec-pin.sh`.
- `openspec/specs/agent-guidance/spec.md`, `continuous-integration/spec.md`, `supply-chain-security/spec.md`, at archive.
- No change to check logic, `openspec/config.yaml`, Node.js, other actions or binaries, rulesets, permissions or settings. No new dependency, account or spending.
- Risks: agents follow the new 2.4.1 text once they take this release; the two loosened instructions are overridden by `AGENTS.md`, and the self-test keeps those lines in place. Derived repositories that edit section 1 of `AGENTS.md` must keep both rules or the template self-test fails.
- Out of scope: presets, dedicated store checkouts and lifecycle actions (all opt-in, none configured), a CI check that forbids them, the new upstream `ponytail-task-to-pr` skill (not vendored), and the residuals tracked in #54 and #57.
