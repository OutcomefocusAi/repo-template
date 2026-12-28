# agent-guidance Specification

## Purpose

Gives every AI agent and tool that opens a repository made from this template one authoritative set of working rules, stored in the repository itself.

## Requirements

### Requirement: AGENTS.md is the single source of repository rules
The repository SHALL contain `AGENTS.md` at its root holding every working rule for agents. Any other instruction file written for the repository, such as `CLAUDE.md`, SHALL only point to `AGENTS.md` and add no rules of its own.

#### Scenario: Claude-based tool opens the repository
- **WHEN** a tool that reads `CLAUDE.md` opens the repository
- **THEN** `CLAUDE.md` contains `@AGENTS.md` and a one-line pointer, and no other rule

#### Scenario: Repo-authored instruction files agree
- **WHEN** a reviewer compares `AGENTS.md` with every other instruction file authored for the repository
- **THEN** no other file states a rule that `AGENTS.md` does not

### Requirement: AGENTS.md carries the sandbox guidance forward
`AGENTS.md` SHALL contain the guidance from openspec-sandbox `AGENTS.md` as merged from PR #1 (or its latest head if not yet merged), with that source commit recorded, adapted only where this proposal says so.

#### Scenario: Source recorded
- **WHEN** a reviewer reads `TEMPLATE_SOURCE.md`
- **THEN** it names the openspec-sandbox commit the `AGENTS.md` text was taken from

#### Scenario: Sections carried over
- **WHEN** a reviewer compares the template `AGENTS.md` with the recorded source
- **THEN** the workflow, Ponytail, order of authority, testing standard, non-negotiables, engineering standards, and writing style sections are present

### Requirement: Docs-only changes skip OpenSpec but keep traceability
`AGENTS.md` SHALL state Woody's docs-only waiver with its source, define docs-only as in the openspec-sandbox source (edits to documentation, including `AGENTS.md`, that add no capability and change no code, configuration, dependencies, CI, or runtime behavior), and require that docs-only changes still have an issue, an `<issue#>-<change-name>` branch, Conventional Commits referencing the issue, a pull request with `Closes #N`, QA review, and Woody's OK before merge.

#### Scenario: Docs-only change
- **WHEN** a change touches only documentation and alters no capability, code, configuration, or behavior
- **THEN** `AGENTS.md` lets it skip the OpenSpec proposal and still requires every traceability step

#### Scenario: Unsure whether docs-only
- **WHEN** an agent cannot tell whether a change is docs-only
- **THEN** `AGENTS.md` tells it to treat the change as not docs-only

### Requirement: AGENTS.md states the effort rule
`AGENTS.md` SHALL require the highest effort or reasoning level available for code, features, releases, design, debugging, testing, review, and verification work, including independent QA of any change, and for any delegated worker doing that work. It SHALL allow normal effort for docs-only changes, OpenSpec archive work, and routine CI or status checks, SHALL require the highest level when unsure, and SHALL leave every approval gate unchanged.

#### Scenario: Agent delegates work
- **WHEN** an agent hands code, feature, release, design, debugging, testing, review, or verification work to a background worker
- **THEN** `AGENTS.md` requires it to choose the highest effort setting offered

#### Scenario: Docs-only, archive, or routine CI work
- **WHEN** an agent does, or delegates, a docs-only change, an OpenSpec archive, or a routine CI or status check
- **THEN** `AGENTS.md` allows normal effort for that work, and independent QA of the change still uses the highest level

#### Scenario: Unsure which effort applies
- **WHEN** an agent cannot tell whether work falls under the normal-effort list
- **THEN** `AGENTS.md` requires the highest effort level

#### Scenario: Approval gates unchanged
- **WHEN** a reviewer compares the approval, QA, and merge rules in `AGENTS.md` before and after this rule changes
- **THEN** no gate is removed or weakened, whatever effort level the work used

### Requirement: AGENTS.md states stack defaults
`AGENTS.md` SHALL list the default stacks (strict TypeScript for web, apps, and APIs; Python 3.12+ with type hints, uv, ruff, pytest for data, AI, and automation; SQL/Postgres for data; Bash only for glue) and require any deviation to be justified in the proposal.

#### Scenario: Project picks a non-default stack
- **WHEN** a first project proposal chooses a language outside the defaults
- **THEN** `AGENTS.md` requires the proposal to justify it

### Requirement: AGENTS.md states testing and security bars
`AGENTS.md` SHALL require unit tests on business logic, at least 80% line coverage on new code, at least 90% on money and critical paths, integration tests at boundaries, Playwright E2E on critical journeys in UI projects, and a failing test first for every bug. It SHALL state the security rules.

#### Scenario: Coverage bar
- **WHEN** a reviewer reads the testing section
- **THEN** it states the 80% and 90% line coverage bars and the E2E rule

#### Scenario: Security rules
- **WHEN** a reviewer reads the security rules
- **THEN** they require secrets only in environment variables or a secret store, input validation, OWASP Top 10 awareness, dependency audits, and pinned dependencies

### Requirement: Ponytail skills are vendored at a pinned commit
The repository SHALL vendor the ponytail, ponytail-review, and ponytail-audit skills under `.agents/skills/` byte for byte from the pinned upstream commit, each with its LICENSE and a SOURCE.md naming the commit, the upstream version, and the SHA-256 of its SKILL.md and LICENSE.

#### Scenario: Vendored copies match
- **WHEN** a reviewer compares SHA-256 values of the vendored SKILL.md and LICENSE files with the same files in `DietrichGebert/ponytail` at the commit named in each SOURCE.md
- **THEN** they match, and they match the SHA-256 values recorded in that SOURCE.md

#### Scenario: Pin records agree
- **WHEN** a reviewer reads `TEMPLATE_SOURCE.md` and each vendored skill's SOURCE.md
- **THEN** both name the same upstream commit and version

#### Scenario: Re-vendor at a commit that changes no vendored file
- **WHEN** the pin moves to a newer upstream commit (for example, earlier, `96608e0` to `ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10`) and `git diff <old> <new> -- skills/ponytail skills/ponytail-review skills/ponytail-audit LICENSE` upstream is empty
- **THEN** every vendored SKILL.md and LICENSE stays byte-identical with the same recorded SHA-256, and each SOURCE.md and the `TEMPLATE_SOURCE.md` Ponytail row name the new full commit, its `git describe --tags` string (in that example `v5.3.3-4-gebd8654`) and the new vendored date

#### Scenario: Re-vendor at a commit that changes a vendored file
- **WHEN** the pin moves to a newer upstream commit and `git diff <old> <new> -- skills/ponytail skills/ponytail-review skills/ponytail-audit LICENSE` upstream is not empty (for example `ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10` to `5cc61361772831d090f2f4c37129580d3be692ff`, which changes only `skills/ponytail-review/SKILL.md`)
- **THEN** the move is its own OpenSpec change approved by the owner that quotes the changed upstream text, each changed SKILL.md or LICENSE is copied byte for byte with its new SHA-256 in its folder's SOURCE.md, each unchanged file keeps its recorded SHA-256, each SOURCE.md and the `TEMPLATE_SOURCE.md` Ponytail row name the new full commit, its `git describe --tags` string (in that example `v5.4.0-3-g5cc6136`) and the new vendored date, the SOURCE.md of a folder whose file changed says which upstream commit changed it, and the Ponytail pin check passes

### Requirement: Skills live in .agents/skills
OpenSpec-generated skills SHALL live in `.agents/skills/openspec/` and `.agents/skills/openspec-*/` as produced by `openspec init --scope project --tools agents` and refreshed with `openspec update` at the pinned version, and `AGENTS.md` SHALL name the skill for each workflow step that has one. The skills SHALL stay in the repository (`skillsScope: project` in `openspec/config.yaml`), SHALL be invoked by skill name, and the repository SHALL carry no OpenSpec slash-command files.

#### Scenario: Skills present
- **WHEN** a reviewer lists `.agents/skills/`
- **THEN** it contains the six OpenSpec workflow skills (propose, explore including at 2.4.2+ its `references/` folder holding `create-change.md` and `project-recovery.md`, apply-change, update-change, sync-specs, archive-change) and the `openspec` router (`SKILL.md` and its `references/` folder, which at 2.4.x holds `answers.md`, `project-config.md` and `where-things-stand.md`), all unmodified from generation

#### Scenario: OpenSpec pin records agree
- **WHEN** a reviewer reads the `@fission-ai/openspec` install line in `.github/workflows/ci.yml`, the OpenSpec rows in the Sources and Tool pins tables of `TEMPLATE_SOURCE.md`, and any `generatedBy` value in the `.agents/skills/openspec/SKILL.md` and `.agents/skills/openspec-*/SKILL.md` files
- **THEN** all of them name the same exact OpenSpec version, and the skills are byte-identical to what that version generates (at 2.1.x to 2.4.x they carry no `generatedBy` stamp)

#### Scenario: Skills are invoked by name
- **WHEN** a reviewer searches `.agents/skills/openspec/` and `.agents/skills/openspec-*/` for `/openspec-`, `/opsx` and `slash command`, and lists the repository for OpenSpec command folders (such as `.claude/commands/opsx/`)
- **THEN** the search finds nothing and no such folder exists

#### Scenario: Skills stay in the repository
- **WHEN** someone runs `openspec update` interactively at the pinned version in the template or a repository created from it
- **THEN** OpenSpec reads `skillsScope: project` from `openspec/config.yaml`, does not offer to switch the skills to a global install, and refreshes them in `.agents/skills/`

#### Scenario: Router keeps the AGENTS.md workflow
- **WHEN** an agent uses the `openspec` router skill to pick a workflow step or to run several steps in order
- **THEN** `AGENTS.md` section 1 states that every step, stop and owner approval it lists still applies, and the router is listed with the generated skills that `AGENTS.md` outranks (section 3)

#### Scenario: Router stops at a missing workflow skill
- **WHEN** an agent asks the `openspec` router (2.3 or later) for a workflow step whose skill is not installed (the core profile installs propose, explore, apply-change, update-change, sync-specs and archive-change)
- **THEN** the generated router tells it to stop at that step and name the skill to add with `openspec config profile` then `openspec update`, not to substitute another workflow, and `AGENTS.md` section 1 says the same and that its steps without a skill (owner approval, verify, independent QA) are still done as it describes

#### Scenario: Lifecycle actions not configured
- **WHEN** a reviewer reads `openspec/config.yaml` and runs `openspec lifecycle actions` at the pinned version (2.3 or later) in the template
- **THEN** the config has no `lifecycle` key, the command lists no actions, so the generated skills skip their lifecycle steps, and `AGENTS.md` section 1 states that adding lifecycle actions is a configuration change that needs its own OpenSpec change and that an action never overrides a step, stop or owner approval in section 1

#### Scenario: Config edits need approval of the exact wording
- **WHEN** an agent is asked to add or change anything in `openspec/config.yaml` (or `config.yml`), including through the router's `references/project-config.md` (2.4 or later), which says a clear request needs no further approval
- **THEN** `AGENTS.md` section 1 requires the agent to show the user the exact wording of the edit and to wait for the user's approval of that wording before editing, even when the request was clear, states that the edit is still a configuration change that goes through OpenSpec, and states that this rule takes precedence over the generated skills

#### Scenario: Agent recovery fixes are non-destructive and reported
- **WHEN** an OpenSpec command returns a JSON error with `recovery: agent` and a `fix`, which the generated skills (2.4 or later) tell the agent to run before retrying
- **THEN** `AGENTS.md` section 1 lets the agent run the fix only when it deletes, overwrites or discards nothing, requires it to report to the user the exact command it ran and the result, treats any fix that would delete, overwrite or discard anything as `recovery: user` (stop and show the user the error and its `fix`), and states that this rule takes precedence over the generated skills

#### Scenario: AGENTS.md rule that outranks the generated skills is removed or weakened
- **WHEN** section 1 of `AGENTS.md` (up to the next level-2 heading) no longer contains the config-edit approval rule, the non-destructive `recovery: agent` rule (its non-destructive limit, its report, or its `recovery: user` fallback) or the statement for each rule that it takes precedence over the generated skills, or one of them is weakened ("must" changed to "may", "Not here", "adding or changing", "(or `config.yml`)", "or the agent cannot tell" or the destructive examples dropped, a clear request exempted, the report negated, or text added after the precedence sentence, which must end its rule), including when the rules are moved to a later section or under their own level-2 heading
- **THEN** the template self-test fails and names the rule that is missing or weakened
