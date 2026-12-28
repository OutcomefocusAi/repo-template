## MODIFIED Requirements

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

