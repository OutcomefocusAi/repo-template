# Proposal: update-template-ponytail-c018488

Tracking issue: [#64](https://github.com/OutcomefocusAi/repo-template/issues/64). Branch: `64-update-template-ponytail-c018488`, from `main` `f42921a86179f17dbb848a6743a3fa183430b870` (OpenSpec 2.4.1, Ponytail `5cc61361772831d090f2f4c37129580d3be692ff`). This is a strictly version/record-only bump covered by Woody's Nov 9, 2026 standing OK: upstream Ponytail commit `c01848810e995f356b91dfcf5d1d24fa8c5dda67` changes no vendored `SKILL.md` or `LICENSE` file, and no spec rule, scenario, or behavior changes (`skip_specs: true`).

## Approval

| What | Words or selected option text | How given, where and when |
| --- | --- | --- |
| Standing OK for version-only template updates | Tapped by Woody in his chat at 2026-11-09 8:34 PM AZ. Card: "Want a standing OK for the weekly template updates? When only the OpenSpec or Ponytail version changes, I'd apply it, Principal QA reviews it, and it merges after a SHIP verdict with no tap from you. Anything bigger still comes to you first." Choice: "Yes, standing OK for version-only bumps". Covers: repo-template PRs that only change OpenSpec or Ponytail versions; these skip the proposal approval tap and the merge tap, and merge after Principal QA's SHIP verdict on the exact head commit with green CI. Not covered: adding spec rules or scenarios, changing behavior, weakening checks, force-push, PATs/permission changes, or anything beyond version/record pins. | Tapped by Woody in his chat at 2026-11-09 8:34 PM AZ. Applies because this change updates only the Ponytail pin records and vendored copies are byte-identical. |

## Why

The weekly repo-template freshness check (Mon Dec 21, 2026) found OpenSpec current at `2.4.1` and Ponytail one commit behind upstream `main`: pinned at `5cc61361772831d090f2f4c37129580d3be692ff` (`v5.4.0-3-g5cc6136`), while upstream `DietrichGebert/ponytail` default-branch `HEAD` is `c01848810e995f356b91dfcf5d1d24fa8c5dda67` (`v5.4.0-4-gc018488`, committed 2026-12-14). Moving the pin keeps the template current with upstream Ponytail as requested.

## What Changes

- Re-vendor `.agents/skills/ponytail/`, `.agents/skills/ponytail-review/`, and `.agents/skills/ponytail-audit/` (`SKILL.md` and `LICENSE`) from `DietrichGebert/ponytail` at `c01848810e995f356b91dfcf5d1d24fa8c5dda67`. Upstream commit `c01848810e995f356b91dfcf5d1d24fa8c5dda67` ("Show recorded subagent usage when older chat totals disagree (#1663)") modifies only `README.md`, `hooks/band/*`, `hooks/ponytail-band-import.js`, and `tests/*`, so `git diff 5cc61361772831d090f2f4c37129580d3be692ff..c01848810e995f356b91dfcf5d1d24fa8c5dda67 -- skills/ponytail skills/ponytail-review skills/ponytail-audit LICENSE` is empty (0 bytes) and all six vendored files remain byte-identical.
- Update `TEMPLATE_SOURCE.md` (Ponytail row in Sources table) and each vendored skill's `SOURCE.md` (`ponytail`, `ponytail-review`, `ponytail-audit`) with:
  - Pinned commit: `c01848810e995f356b91dfcf5d1d24fa8c5dda67`
  - `git describe --tags`: `v5.4.0-4-gc018488`
  - File link at `c01848810e995f356b91dfcf5d1d24fa8c5dda67`
  - Date vendored: `2026-12-21`
  - Unchanged, verified SHA-256 hashes of each `SKILL.md` and `LICENSE`.
- OpenSpec remains pinned at `2.4.1`; no workflow, script, `AGENTS.md`, or spec file changes.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

None (`skip_specs: true`). The existing `agent-guidance` requirement "Ponytail skills are vendored at a pinned commit" already defines the "Re-vendor at a commit that changes no vendored file" scenario.

## Impact

- `TEMPLATE_SOURCE.md` (one table row).
- `.agents/skills/ponytail/SOURCE.md`, `.agents/skills/ponytail-review/SOURCE.md`, `.agents/skills/ponytail-audit/SOURCE.md` (pin metadata rows).
- No workflow files changed (`Workflow files changed: no`).
- No spec rules, scenarios, scripts, or dependencies added or modified.
