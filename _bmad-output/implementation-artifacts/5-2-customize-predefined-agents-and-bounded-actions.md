# Story 5.2: Customize predefined agents and choose what actions they may take

Status: ready-for-dev

## Story

As a user,
I want to customize Ernest’s predefined agents and choose which actions they are allowed to take,
so that I can shape automation around my preferences without losing control.

## Acceptance Criteria

1. **Given** the user opens the agent configuration surface
   **When** predefined agents are shown
   **Then** the product presents the available predefined agents clearly
   **And** the user can understand each agent’s purpose without technical expertise.
2. **Given** the user chooses a predefined agent
   **When** they customize it
   **Then** they can adjust relevant settings for that agent
   **And** the changes remain within the product’s bounded-agent trust model.
3. **Given** the user reviews allowed actions for an agent
   **When** they change those permissions
   **Then** the product allows them to enable or disable approved actions such as categorize/tag, draft reply, extract tasks, suggest calendar actions, create reminders, prepare summaries, move email between sections/categories, or call approved tools where supported
   **And** the resulting configuration remains understandable and explicit.
4. **Given** an action would exceed the product’s trust boundary
   **When** the user reviews or configures agent capabilities
   **Then** the product does not allow unsupported or unsafe capabilities to be silently enabled
   **And** trust-sensitive boundaries remain explicit.
5. **Given** the user saves predefined-agent customizations
   **When** the configuration is applied
   **Then** the resulting settings persist and are used by relevant AI/agent flows
   **And** the user can still understand what that agent is allowed to do.
6. **Given** the product is used on iPhone and Mac
   **When** agent customization and allowed-action controls are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
7. **Given** accessibility is required
   **When** agent settings and allowed-action controls are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
8. **Given** agent customization changes what Ernest may do on the user’s behalf
   **When** configurations are changed or applied
   **Then** the resulting state remains grounded in approved trust/audit boundaries
   **And** the implementation preserves explicit user control over bounded automation.

## Tasks / Subtasks

- [ ] Build predefined-agent configuration surface (AC: 1, 2, 6, 7)
  - [ ] Present predefined agents clearly with understandable purposes.
  - [ ] Allow entry into per-agent configuration.
  - [ ] Preserve calm, native settings/navigation behavior on iPhone and Mac.
- [ ] Implement allowed-action controls for predefined agents (AC: 2, 3, 4, 5, 8)
  - [ ] Present supported actions clearly and explicitly.
  - [ ] Allow enable/disable or equivalent bounded configuration where supported.
  - [ ] Prevent unsafe or unsupported capabilities from being silently enabled.
- [ ] Persist and enforce predefined-agent customization state (AC: 5, 8)
  - [ ] Save configuration coherently and surface it back to the user.
  - [ ] Ensure relevant agent flows consume the updated allowed-action configuration.
- [ ] Connect configuration changes to approved trust/audit boundaries (AC: 8)
  - [ ] Record meaningful agent configuration changes through approved mechanisms.
  - [ ] Preserve user-control semantics and trust traceability.
- [ ] Add tests for predefined-agent customization behavior (AC: 1, 2, 3, 4, 5, 6, 7, 8)
  - [ ] Feature tests for allowed-action persistence, unsupported-action blocking, and configuration rendering.
  - [ ] UI tests for predefined-agent settings flows on iPhone and Mac.
  - [ ] Accessibility checks for control labels, hierarchy, and focus behavior.

## Dev Notes

### Story Intent

This story should let users shape Ernest’s predefined agents without turning setup into a complex automation builder. The user should be able to understand what an agent is for, what it may do, and how to keep it bounded. This is about controlled customization, not full free-form agent creation yet.

### Relationship to Earlier Work

- Story 5.1 established the AI processing permission model.
- Story 5.2 should build on that foundation by letting users customize predefined agents inside clear trust boundaries.
- Story 5.3 can later expand into creating fully custom agents.

### Relevant Requirements

- FR30: users can customize predefined agents. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- FR32: users can define what actions an agent is allowed to take for a category of email. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- FR33–FR40 define the supported action classes: categorize/tag, draft replies, extract tasks, suggest calendar actions, create reminders, move email, prepare summaries, and call approved external tools. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- PRD positioning and risk mitigations emphasize bounded delegation, explicit trust controls, and user governability. [Source: _bmad-output/planning-artifacts/prd.md#Innovation--Novel-Patterns] [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]
- Architecture identifies bounded agent permissions and action safety as cross-cutting concerns, with AI runtime and audit/trust boundaries relevant here. [Source: _bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### Architecture Compliance

- Put agent customization UI in `Features/Agents/` as defined by the architecture mapping. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Keep the source of truth for agent configuration and allowed actions out of ad hoc UI state; route through approved domain/runtime boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve provider-agnostic and model-agnostic configuration semantics where possible. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain feature-owned state and unidirectional data flow for agent settings. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Record meaningful configuration changes through local-first audit/trust capture. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Keep user-facing descriptions friendly and technical detail separated into internal structures. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- The product should make agent behavior understandable and controllable without overwhelming mildly tech-savvy users. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges]
- Trust cues should come from clear permissions, predictable behavior, and visible control. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- Advanced capability should appear progressively rather than all at once. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns]
- The UI should feel calm and Apple-native, not like a dense automation rules engine. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve understandable labels, readable hierarchy, and keyboard/focus clarity where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Agent execution is on-device first with optional backend-assisted remote AI tasks, so allowed actions must remain compatible with that model. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]
- Unsafe capabilities must not cross trust boundaries such as sending email without explicit permission. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Configuration persistence and enforcement should integrate with local-first state and runtime consumption. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]

### Suggested File Targets

- `Features/Agents/PredefinedAgentListView.swift`
- `Features/Agents/PredefinedAgentDetailView.swift`
- `Features/Agents/AllowedActionsView.swift` or equivalent action-control surface
- `Features/Agents/AgentsViewModel.swift` or equivalent feature-state types
- `Core/AIAgentRuntime/` integration for bounded action enforcement
- `Core/AuditTrust/` integration for configuration change capture
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for allowed-action toggling, persistence, unsupported-capability blocking, and trust-boundary enforcement. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for predefined-agent customization flows on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, list/detail navigation, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring prohibited capabilities cannot be silently configured into unsafe behavior. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Scope Boundaries / Anti-Drift

- Do not implement full custom-agent creation here.
- Do not expose raw low-level runtime internals in the settings UI.
- Do not blur the distinction between allowed actions and actual send/delete permission boundaries.
- Do not turn the UI into an advanced programming/rule-authoring surface.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Agent-Workflows`
- `_bmad-output/planning-artifacts/prd.md#Innovation--Novel-Patterns`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 5.1 used as AI-permission continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 5.2 for predefined-agent customization and bounded allowed actions.
- Kept full custom-agent creation out of scope for the next story.
- Preserved explicit bounded-action and trust-control semantics.

### File List

- `_bmad-output/implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md`
