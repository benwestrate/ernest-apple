---
name: bmad-linear
description: Use Linear as the source of truth for BMAD epics, stories, sprint state, implementation reviews, deferred work, quick-dev specs, and retrospectives. Use alongside any bmad-* skill that creates, reads, validates, implements, reviews, reprioritizes, or reports on implementation work.
---

# BMAD Linear

Use the connected Linear app for BMAD implementation tracking. Keep PRDs, architecture, UX, research, readiness reports, and repository context in Git-backed Markdown.

## Preflight

1. Load `_bmad/bmm/config.yaml` and resolve the configured workspace, team, project, required label, and cycle policy.
2. Confirm the Linear app is connected. Read the team, project, labels, statuses, milestones, current cycle, and matching issues before any write.
3. Require exactly one current cycle for sprint-planning and sprint-status workflows. If none exists, stop with instructions to enable or create one in Linear; never fall back to project-wide sprint semantics.
4. Treat Linear as authoritative. Never write `_bmad-output/implementation-artifacts`, `planning-artifacts/epics.md`, or `sprint-status.yaml`.
5. Never put secrets, credentials, tokens, OAuth client IDs, or private keys in Linear. Use the repository's 1Password policy.

## Entity Contract

- Project: `Ask Ernest` under team `Ben Westrate`.
- Epic: project milestone named `Epic <N>: <title>` with the epic goal in its description.
- Story: project issue assigned to its milestone. Prefix the title with `<N>.<M>` and end the description with `BMAD key: <N>-<M>`.
- Implementation contract or retrospective: Linear document attached to the project.
- Story validation, execution log, test evidence, or review: structured comment on the story issue; keep the approved story specification and task checklist in the issue description.
- Deferred work: separate Backlog issue related to its source story and labeled `BMAD`, `Deferred`, and `Improvement`.
- Quick dev: issue labeled `BMAD` and `Improvement`; store the approved spec in the issue description.

Use the numeric BMAD key as the stable idempotency key. Before creating an entity, list or search within the configured project and update the matching key instead. When updating labels, first read the issue and preserve unrelated labels.

## State Contract

| BMAD | Linear |
| --- | --- |
| backlog | Backlog |
| ready-for-dev | Todo |
| in-progress | In Progress |
| review | In Review |
| done | Done |
| canceled | Canceled |

Assign an issue to `me` when work begins. Leave Backlog and Todo issues unassigned unless the user chooses an owner. Assign sprint work to the current cycle. Derive epic progress from milestone issues; do not create a parallel epic status field.

## Workflow Mapping

- Create epics and stories: upsert milestones and Backlog issues directly from approved planning inputs.
- Sprint planning: select project issues, assign them to the current cycle, and report the resulting cycle scope.
- Create story: select the lowest ordered Backlog issue in the current cycle unless a key or issue ID is supplied; enrich its description and move it to Todo.
- Validate story: add a validation comment. Move it to Todo only when it passes; otherwise leave it in Backlog with actionable findings.
- Dev story and QA: move Todo to In Progress, assign `me`, update checkboxes, link code or PRs, and append test evidence as comments.
- Code review: move to In Review, add structured findings as comments, then move to In Progress when fixes are required or Done when all acceptance criteria pass.
- Quick dev: create or reuse a Linear issue before implementation; use its description as the approved spec and comments for review evidence.
- Correct course: draft a project document first and apply issue or milestone changes only after approval.
- Retrospective: create one project document named `Epic <N> Retrospective` and link the milestone and relevant issues.
- Sprint status: read only the current cycle plus its project milestones and issue relations; report counts, blockers, risks, and next story without writing a status file.
- BMAD help: present Linear issue IDs and URLs as implementation workflow inputs and outputs.

## Write Discipline

- Read before write and batch related mutations.
- Preserve existing issue content, labels, relations, assignees, cycle, and links unless the workflow explicitly changes them.
- Record source references as repository-relative paths, never machine-specific absolute paths.
- After a write, fetch the entity and verify title/key, project, milestone, state, cycle, labels, and required content.
- Report Linear URLs and any blocker. Do not claim completion until remote verification succeeds.
- When a generic BMAD editorial, distillation, checkpoint, or review task starts from a Linear entity, write its result back to that entity. When it starts from an allowed local planning document, keep the result file-backed.
