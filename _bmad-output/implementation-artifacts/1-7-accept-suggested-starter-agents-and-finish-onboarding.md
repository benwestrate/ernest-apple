# Story 1.7: Accept suggested starter agents and finish onboarding

Status: ready-for-dev

## Story

As a new user,
I want Ernest to suggest a useful starter setup,
so that I can reach value quickly without complex configuration.

## Acceptance Criteria

1. **Given** a user has connected a supported email account
   **When** onboarding proceeds to agent setup
   **Then** Ask Ernest presents a starter set of suggested agents
   **And** the suggestions are framed as a fast default starting point.
2. **Given** the starter agent suggestions are shown
   **When** the user accepts the suggested setup
   **Then** the default agent configuration is created successfully
   **And** onboarding continues without requiring advanced customization.
3. **Given** the product's v1 onboarding is trust-sensitive
   **When** starter agents are introduced
   **Then** the UI makes clear that users can accept first and customize later
   **And** the flow avoids overwhelming the user with deep configuration during onboarding.
4. **Given** agent setup cannot be completed successfully
   **When** onboarding attempts to create the starter configuration
   **Then** the app shows an explicit recovery state
   **And** the user is given a clear next step to retry or continue safely if appropriate.
5. **Given** the user finishes the starter setup step
   **When** onboarding completes
   **Then** the user is taken toward their first useful inbox experience
   **And** the resulting setup is ready for later agent customization stories.

## Tasks / Subtasks

- [ ] Build starter-agent suggestion step in onboarding (AC: 1, 3)
  - [ ] Present a small useful starter set of predefined agents.
  - [ ] Explain the accept-first/customize-later model clearly.
  - [ ] Avoid deep configuration controls during onboarding.
- [ ] Create default starter configuration on acceptance (AC: 2, 5)
  - [ ] Persist selected starter-agent defaults using the agent configuration boundary.
  - [ ] Ensure the resulting setup is available to later agent customization stories.
  - [ ] Advance onboarding toward the first useful inbox.
- [ ] Implement recovery for starter setup failure (AC: 4)
  - [ ] Show explicit, trust-preserving failure states.
  - [ ] Offer retry or safe continuation where product rules allow.
- [ ] Add tests for starter setup and onboarding completion (AC: 1, 2, 3, 4, 5)
  - [ ] Feature tests for suggestions, acceptance, persistence, failure, retry, and completion routing.
  - [ ] UI/accessibility tests for the starter-agent card or setup surface.

## Dev Notes

### Story Intent

This story helps new users finish onboarding with a useful default assistant setup. It should keep onboarding light and confidence-building while preserving later customization through Epic 5.

### Relationship to Earlier Epic 1 Stories

Account connection must already be available before this story can complete its happy path. This story bridges account setup into the first useful inbox experience.

### Relevant Requirements

- FR29 requires users to use predefined agent templates for common categories of email. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- UX describes onboarding as connecting an inbox and then auto-suggesting predefined agents in v1. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#User-Journey-Flows]
- Architecture maps agent configuration and lifecycle to `Features/Agents`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]

### Architecture Compliance

- Keep onboarding responsible for presenting and accepting starter setup, not owning all future agent customization logic. [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Persist starter-agent configuration through the same domain pathway later agent settings will use. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Translate setup failures into user-safe recovery states. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Onboarding should introduce AI assistance progressively and avoid complexity fatigue. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Suggested agents should feel like a useful default, not a hard commitment. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#User-Journey-Flows]
- Preserve accessibility for cards, toggles, continue buttons, and recovery actions. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Features/Onboarding/`
- `Features/Agents/`
- `Core/AIAgentRuntime/` or agent configuration domain layer as appropriate
- onboarding and agent configuration tests

### Testing Requirements

- Add tests for starter-agent suggestion rendering and accept-first/customize-later copy presence.
- Add tests for default configuration creation and onboarding completion routing.
- Add failure/retry and accessibility coverage.

### Scope Boundaries / Anti-Drift

- Do not implement full custom-agent creation or advanced agent settings here.
- Do not require users to tune model choices, tools, or action permissions during onboarding.
- Do not start autonomous actions from starter setup without explicit later permission boundaries.

### References

- `_bmad-output/planning-artifacts/prd.md#Agent-Workflows`
- `_bmad-output/planning-artifacts/ux-design-specification.md#User-Journey-Flows`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.7 as a ready-for-dev implementation artifact.
- Scoped this to suggested starter setup and onboarding completion.

### File List

- `_bmad-output/implementation-artifacts/1-7-accept-suggested-starter-agents-and-finish-onboarding.md`
