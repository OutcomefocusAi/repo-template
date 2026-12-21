# Design: update-template-ponytail-c018488

## Context

`openspec/specs/agent-guidance/spec.md` specifies that when the Ponytail pin moves to a newer upstream commit whose `git diff <old> <new> -- skills/ponytail skills/ponytail-review skills/ponytail-audit LICENSE` is empty, every vendored `SKILL.md` and `LICENSE` stays byte-identical with the same recorded SHA-256, and `TEMPLATE_SOURCE.md` plus each `SOURCE.md` record the new full 40-character commit, its `git describe --tags` string, and the new vendored date. `scripts/check-ponytail-pin.sh` enforces agreement across all four markdown records and the six vendored files on disk.

## Decisions

1. **Use `skip_specs: true` in `.openspec.yaml`.** The change alters no specification requirement or scenario and stays strictly inside Woody's Nov 9, 2026 standing OK for version/record-only bumps.
2. **Copy vendored files directly from upstream `c01848810e995f356b91dfcf5d1d24fa8c5dda67` and verify byte-identity.** Confirm `git diff` on `.agents/skills/ponytail*/SKILL.md` and `LICENSE` is empty and every SHA-256 matches the recorded hash.
3. **Archive as the last commit in the implementation PR.** Per `AGENTS.md` and Woody's standing workflow rule, run `openspec archive update-template-ponytail-c018488 --skip-specs --yes` as the final commit before Principal QA reviews.
