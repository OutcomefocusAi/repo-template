# Source of this vendored skill

This folder is a vendored copy of a third-party agent skill. Do not edit `SKILL.md` or `LICENSE` here. Local rules and overrides belong in the repo-root `AGENTS.md`, which takes precedence over this skill.

| Field | Value |
|-------|-------|
| Upstream repository | https://github.com/DietrichGebert/ponytail |
| Upstream path | `skills/ponytail-review/SKILL.md` |
| Pinned commit | `5cc61361772831d090f2f4c37129580d3be692ff` |
| Upstream version | 5.4.0 plus three commits; `SKILL.md` changed upstream in `c11c373` ("fix(skills): check the values next to every limit in review"), `LICENSE` unchanged since `ebd8654` (`git describe --tags`: `v5.4.0-3-g5cc6136`) |
| File at that commit | https://github.com/DietrichGebert/ponytail/blob/5cc61361772831d090f2f4c37129580d3be692ff/skills/ponytail-review/SKILL.md |
| License | MIT, Copyright (c) 2026 DietrichGebert (see `LICENSE` in this folder) |
| Date vendored | 2026-12-14 |
| Modified | No. `SKILL.md` and `LICENSE` are byte-for-byte copies of the upstream files at the pinned commit. |
| SHA-256 of `SKILL.md` | `d8cd6b9566e0c92907a6fd9a503860a4e332548f4a2c078aba63ab213d5a89da` |
| SHA-256 of `LICENSE` | `fb1bc6909ac3ef82d5c22106e32ef682b0cff66788fa915fb9b53b15c9d2f3ab` |

## How to update

Updating this skill is its own OpenSpec change that needs owner approval:

1. Fetch upstream at the new commit SHA.
2. Diff the upstream `skills/ponytail/SKILL.md`, `skills/ponytail-review/SKILL.md`, and `skills/ponytail-audit/SKILL.md` against the vendored copies.
3. Check that nothing in the diff conflicts with the precedence rules in `AGENTS.md`.
4. Copy the files unchanged, along with `LICENSE`.
5. Update this file: pinned commit, upstream version, SHA-256 of `SKILL.md` and `LICENSE`, and date vendored.
