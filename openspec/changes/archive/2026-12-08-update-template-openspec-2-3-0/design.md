# Design

## Context

See proposal.md for why. Gate 1 (2026-12-07, scratch clone of `main` `9e66c00`, isolated `HOME`) regenerated the skills at 2.3.0 and ran the full suite with only the pin, cutoff, skills and `TEMPLATE_SOURCE.md` rows changed: every check passed, including `check-openspec-skills.sh` against real 2.3.0 ("10 generated file(s) match"), and the self-tests failed 212/214 on two cases that hard-code the 2.2.0 file set. The checks compare whatever the pinned version generates, so no check logic needs to change.

## Goals / Non-Goals

**Goals:**
- The template pins 2.3.0 and commits exactly what 2.3.0 generates.
- Self-tests describe the 2.3.0 file set, and a file left over from 2.2.0 is proven to fail CI.
- `AGENTS.md` describes how the 2.3 skills behave in this template (missing-skill stop, lifecycle steps skipped).

**Non-Goals:**
- Configuring lifecycle actions, or a check that forbids them (not covered by the approval).
- Changing any check script's logic, Ponytail, or Node.js.

## Decisions

1. **Cutoff `2026-12-03T00:00:00Z`.** The first whole UTC hour after the 2.3.0 publish (2026-12-02T23:50:10Z), in the past, the same rule as earlier bumps. Alternative, a later date: it would admit more transitive versions for no gain.
2. **Regenerate, never hand-edit.** `openspec update` then `openspec init --scope project --tools agents --profile core` at 2.3.0, from a wrapper that sets `HOME`, `XDG_*` to a temporary directory and `OPENSPEC_TELEMETRY=0`. The `without-skills.md` deletion is taken as generated. Alternative, keep `without-skills.md` as a local reference: the generated-skills check would fail it as extra, and the 2.3 router no longer reads it.
3. **Self-test retargeting.** The match case expects 10 files. The deleted-router-reference case moves to `references/where-things-stand.md`, the one router reference no other case deletes or edits (`answers.md` is covered by the edit and deleted-folder cases). A new case writes and stages a `references/without-skills.md` and expects the generated-skills check to fail it with an `extra` annotation and the custom-skill hint: it is the realistic leftover when a derived repository bumps the pin without regenerating. Each case is written first and shown to fail on the 2.2.0 tree. Alternative, derive the expected count from the reference tree: it would make the count assertion meaningless.
4. **Docs.** One added passage in `AGENTS.md` section 1, next to the existing router note. It names a missing skill by example and says the section 1 steps without a skill (owner approval, verify, independent QA) are done as `AGENTS.md` describes, because the 2.3 router maps "check the code against a change" to `openspec-verify-change`, which the core profile does not install, and would otherwise stop there (found in the Ponytail review, task 4.3). Also version text in `TEMPLATE_SOURCE.md` (rows, cutoff, "2.1.x to 2.3.x write none") and the `check-openspec-pin.sh` header comment. `openspec/config.yaml` is left as is.
5. **Lifecycle stays unconfigured.** The template keeps no `lifecycle` key, so `openspec lifecycle actions` reports none and the skills skip every lifecycle step. Verified by command output in `evidence/`, not by a new CI check, since a check would be new scope.
6. **Verification.** Full local suite with an isolated `HOME`, `check-openspec-skills.sh` against the real 2.3.0 CLI, the mutation driver from the 2.2.0 change copied into `evidence/` and rerun unchanged (no check logic changes, so every existing mutant must still be killed), and the Ponytail review of `git diff main...HEAD`.

## Risks / Trade-offs

- [Agents follow new instructions after the bump] → recorded in proposal and `AGENTS.md`; the generated text is byte-checked against 2.3.0 in CI.
- [A derived repository adds lifecycle actions that run tools without asking (`auto`)] → `AGENTS.md` section 1 says adding them needs its own OpenSpec change and an action never overrides a step, stop or approval.
- [Self-test count is hard-coded] → intentional; a future version that changes the file set must update it in its own change, which is the signal Gate 1 relies on.

## Migration Plan

One pull request. Rollback is a revert of the squash commit, which restores 2.2.0 and its 11 files; no state outside the repository changes.
