# Design: update-template-openspec-2-2-0

## Context

See proposal.md (Why). Gate 1 (2026-11-30, scratch clone of `main` `3e538bc`, OpenSpec 2.2.0 with an isolated `HOME`) found:

- `openspec update` and `openspec init --scope project --tools agents --profile core` leave the six `openspec-*` skills and `.openspec-target` byte-identical and add `.agents/skills/openspec/` (four files).
- With the pin bumped, every check passes (self-tests 163/163, `check-openspec-skills.sh` "7 generated file(s) match"), and still passes after a line is appended to the router's `SKILL.md` or the router folder is deleted: `check-openspec-skills.sh` lists only `.openspec-target` and `openspec-*`.
- `check-em-dash.sh`, `check-openspec-pin.sh` (stamp scan and Sources row), `AGENTS.md` and `TEMPLATE_SOURCE.md` name only `openspec-*`.

QA's #49, #50 and #51 are in `check-openspec-pin.sh`: the npm config write pattern needs `config|c` right after `npm` and `set|edit` right after that; install lines are found only by `@fission-ai/openspec@`; only `.github/workflows/` is scanned.

## Goals / Non-Goals

**Goals:** the router is guarded exactly like the other generated skills; #49, #50, #51 closed; every existing check at least as strict; failing-first tests and a mutation pass for each new condition.

**Non-Goals:** changing the six workflow skills, the profile (`core`), Ponytail or Node.js; detecting a package name assembled at run time; `check-workflows.sh` coverage of composite actions.

## Decisions

1. **Generated paths are an explicit list.** Both the skills check and the pin check's stamp scan use `.agents/skills/openspec` (exact name) plus the `openspec-*` glob, not `openspec*`. Alternative `openspec*` was rejected: it would also claim a custom skill such as `openspecs/` and flag it as extra. A missing router `SKILL.md` is skipped by the stamp scan (the skills check reports it as missing).
2. **Em-dash exclusion is the exact folder** `':(exclude,glob).agents/skills/openspec/**'`. The router is generated text that `AGENTS.md` section 7 says stays as the tool wrote it, and the skills check already fails any hand edit to it, so excluding it adds no blind spot; a look-alike path (`.agents/skills/openspec.md`, `.agents/skills/openspecs/`) stays checked and has a test.
3. **Sources row label** becomes `` `.agents/skills/openspec/` and `.agents/skills/openspec-*/` ``, and the pin check looks for exactly that label, so a row that still names only `openspec-*` fails as missing.
4. **#49 pattern.** A line fails when it mentions `npmrc`, or matches `npm` followed by any tokens that are not shell separators (`;`, `&`, `|`) then the word `config` or one of the abbreviations npm accepts for it, `c`, `con`, `conf` or `confi` (QA fix round D1; npm 11.21.1 rejects `co`), then any such tokens, then `set` or `edit`; or `npm` followed only by option tokens (each starting with `-`, optionally with one value token) then `set`. The old patterns stay as alternatives, so nothing they caught passes now. As before, `npm` is not anchored at a word start, so `pnpm config set` (which writes the same `.npmrc`) matches too; matching is case-insensitive as before. Alternative "options only" around `config` was rejected because npm also takes space-separated option values (`--location user`). `npm config get` and `npm config list` still pass (guard tests).
5. **#50, every mention is an install.** Each scanned line that contains `@fission-ai/openspec` (case-insensitive) is either a valid pinned install line or an error, whatever the tool (npm, npx, yarn, pnpm) or context (comment, URL). After the shape checks, the first valid install line is the install; each further one is annotated "more than one OpenSpec install". The version-record logic is unchanged for lines that carry `@<version>`.
6. **#51 scan list.** `files=(.github/workflows/*.yml .github/workflows/*.yaml .github/actions/**/action.yml .github/actions/**/action.yaml)` with `globstar`, `nullglob` and `dotglob` (QA fix round D2: without `dotglob`, `**` skips dot-directories such as `.github/actions/.setup/`; with it, the workflow globs also take dot-files, which only widens the scan, and the skill globs start with a literal name, so they are unchanged); the same loop applies every rule, and messages say "workflows and composite actions".
7. **Tests.** `scripts/test-template-scripts.sh`: the stub reference copies `openspec` and `openspec-*`; router cases for edited `SKILL.md`, edited and deleted reference file, deleted `SKILL.md`, deleted folder, extra tracked and untracked files in the router folder, the custom look-alike skill, and the hint text; em-dash cases for the router and look-alike paths; pin cases for each #49 form plus read-only guards, each #50 form, a duplicate pinned line, router stamp state, the Sources row label, and composite actions (`action.yml` and `action.yaml`, nested). `pin()` also diffs and cleans `.github/actions`.
8. **Mutation pass.** A driver in `evidence/` applies one literal mutant at a time (each new condition flipped or narrowed or widened) to a scratch clone and runs the self-tests; every mutant must fail at least one test.

## Risks / Trade-offs

- [A derived repository installs OpenSpec in two jobs or names the package in a workflow comment] → it now fails with a clear annotation; it can install once (or move the note out of the workflow). Recorded in the proposal.
- [The #49 config pattern flags an unusual harmless line such as `npm run c set`] → fail closed; the line can be reworded.
- [The router chains several skills] → `AGENTS.md` section 1 states the gates still apply, and section 3 ranks the router below `AGENTS.md`.

## QA fix round (PR #53, SHIP-WITH-FIXES at 7bcad53)

- D1 (Medium): `con`, `conf` and `confi` added to both `config` alternatives (decision 4). Real npm 11.21.1 with a temporary `HOME` writes `~/.npmrc` for each and rejects `co` (`evidence/6.1-failing-self-tests.txt`).
- D2 (Low): `dotglob` added to the `shopt` line (decision 6).
- Optional gaps from the report: guard tests for `npm -g set` (short option before `set`), `NPM CONFIG SET` (letter case) and `npm set-script` (the `npm set` word boundary), with mutants m26 to m35 for the new and guarded logic. Pass 1 left m35 alive (the word boundary after `set` in the options form), so `npm --prefix ./tools set-script` became a guard test before pass 2.
- QA residuals R1 to R5 stay in #54.

## Migration Plan

One pull request. Rollback is a revert of the squash commit; no state outside the repository changes.
