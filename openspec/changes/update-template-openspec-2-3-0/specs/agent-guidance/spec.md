# Spec Delta

## MODIFIED Requirements

### Requirement: Skills live in .agents/skills
OpenSpec-generated skills SHALL live in `.agents/skills/openspec/` and `.agents/skills/openspec-*/` as produced by `openspec init --scope project --tools agents` and refreshed with `openspec update` at the pinned version, and `AGENTS.md` SHALL name the skill for each workflow step that has one. The skills SHALL stay in the repository (`skillsScope: project` in `openspec/config.yaml`), SHALL be invoked by skill name, and the repository SHALL carry no OpenSpec slash-command files.

#### Scenario: Skills present
- **WHEN** a reviewer lists `.agents/skills/`
- **THEN** it contains the six OpenSpec workflow skills (propose, explore, apply-change, update-change, sync-specs, archive-change) and the `openspec` router (`SKILL.md` and its `references/` folder, which at 2.3.x holds `answers.md` and `where-things-stand.md`), all unmodified from generation

#### Scenario: OpenSpec pin records agree
- **WHEN** a reviewer reads the `@fission-ai/openspec` install line in `.github/workflows/ci.yml`, the OpenSpec rows in the Sources and Tool pins tables of `TEMPLATE_SOURCE.md`, and any `generatedBy` value in the `.agents/skills/openspec/SKILL.md` and `.agents/skills/openspec-*/SKILL.md` files
- **THEN** all of them name the same exact OpenSpec version, and the skills are byte-identical to what that version generates (at 2.1.x to 2.3.x they carry no `generatedBy` stamp)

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
