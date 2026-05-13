# Story 5.7: Preserve trust through agent, automation, and AI configuration edge states

Status: ready-for-dev

## Story

As a user,
I want agent, automation, integration, and AI configuration flows to remain understandable when something is unavailable, denied, partial, or fails,
so that I can keep using Ernest’s advanced features without losing trust or control.

## Acceptance Criteria

1. **Given** the user is working with AI mode settings, predefined agents, custom agents, automation outputs, integrations, or workflow-model selection
   **When** a denied, unavailable, stale, partial, invalid, or failed state occurs
   **Then** the product shows explicit, calm, user-safe feedback
   **And** the user understands what happened and what they can do next.
2. **Given** a feature is partially usable despite some unavailable configuration or data
   **When** the user continues the flow
   **Then** the product preserves the useful parts of the experience
   **And** the user is not blocked unnecessarily from safe progress.
3. **Given** a local/remote permission, integration, or workflow-model constraint prevents an advanced AI/agent path
   **When** the limitation is shown
   **Then** the product distinguishes clearly between what is disallowed, what is unavailable, and what can still be done locally or manually
   **And** it does not imply stronger capability than the system actually has.
4. **Given** the user abandons or exits an agent/configuration flow during an error or limitation state
   **When** they return later or continue elsewhere in the product
   **Then** the resulting state remains understandable and safe
   **And** the product does not leave behind misleading configuration or trust cues.
5. **Given** the product is used on iPhone and Mac
   **When** Epic 5 edge states are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** Epic 5 edge-state messaging, prompts, and controls are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** agent, integration, and AI-configuration flows affect trust-sensitive behavior
   **When** edge states are shown
   **Then** user-facing messaging remains grounded in approved runtime and trust/audit data
   **And** the implementation does not fabricate readiness, permission, or capability that the system does not actually have.

## Tasks / Subtasks

- [ ] Audit and unify edge-state handling across Epic 5 surfaces (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Review AI mode settings, agent configuration, custom-agent creation, helpful automation outputs, integrations, and workflow-model selection for consistency.
  - [ ] Define clear distinctions among denied, unavailable, stale, partial, invalid, unresolved, and safe-to-continue states.
  - [ ] Align edge-state behavior across iPhone and Mac.
- [ ] Preserve partial usability and safe continuation paths (AC: 2, 3, 4, 7)
  - [ ] Ensure users can keep using the parts of advanced features that remain valid.
  - [ ] Preserve understandable return/exit states after interruption or abandonment.
  - [ ] Prevent stale or invalid configurations from being presented as active and ready.
- [ ] Standardize trust-safe messaging for AI/agent limitations (AC: 1, 3, 5, 6)
  - [ ] Keep copy explicit, calm, and user-safe.
  - [ ] Distinguish capability, permission, and availability limitations clearly.
  - [ ] Preserve consistent accessibility semantics and focus behavior.
- [ ] Ground edge states in approved runtime and trust/audit boundaries (AC: 7)
  - [ ] Ensure user-facing limitation messaging reflects actual system state.
  - [ ] Avoid UI-only inferred certainty about agent or AI capability.
- [ ] Add tests for Epic 5 edge-state behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for partial-usability logic, invalid/denied-state handling, and safe continuation semantics.
  - [ ] UI tests for representative edge states on iPhone and Mac.
  - [ ] Accessibility checks for labels, prompts, messaging clarity, and focus behavior.

## Dev Notes

### Story Intent

This story is the hardening and polish story for Epic 5. By this point, the user can control AI modes, configure agents, create custom agents, use contextual integrations, and select models for workflows. Those capabilities create many new ways for the system to be partially available, permission-limited, or misconfigured. This story should make advanced capability feel dependable rather than fragile.

### Why This Story Is Warranted

Epic 5 introduces the densest concentration of advanced trust-sensitive controls in the product. Without a dedicated edge-state story, users could easily be left confused about whether a capability is blocked by mode settings, denied by permissions, unsupported by a workflow/model combination, or merely unavailable temporarily. That ambiguity would directly undermine the bounded-control model.

### Relationship to Earlier Epic 5 Stories

- Story 5.1 established AI processing mode controls.
- Story 5.2 established predefined-agent customization.
- Story 5.3 established custom-agent creation.
- Story 5.4 established helpful automation outputs.
- Story 5.5 established contextual integrations and approved tools.
- Story 5.6 established workflow-level model selection and remote-dependency clarity.
- Story 5.7 should harden all of those surfaces and unify their edge-state behavior.

### Relevant Requirements

- PRD technical constraints and implementation considerations require explicit remote-AI opt-in, bounded permissions, and clarity about remote dependence. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints] [Source: _bmad-output/planning-artifacts/prd.md#Implementation-Considerations]
- PRD reliability requirements say failures must preserve trust and recoverability rather than causing silent harmful behavior. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- PRD risk mitigations emphasize trust through understandable, recoverable system behavior. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]
- Architecture requires friendly user-facing errors, local-first trust/audit capture, and explicit cross-cutting handling of agent permissions, AI routing, and failure behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- UX requires calm, helpful feedback and progressive, understandable advanced capability. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns]

### Architecture Compliance

- Do not build a separate feature-agnostic control plane that bypasses existing feature ownership; standardize behavior through patterns while keeping settings, agents, and automation features responsible for their own state. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Structure-Patterns]
- Maintain feature-owned state and unidirectional data flow for all Epic 5 edge-state handling. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Keep user-facing limitation copy honest and technical details separated into internal logs/records. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Ground limitation and availability messaging in actual runtime/integration/trust state rather than optimistic UI assumptions. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve meaningful audit/trust traceability for important configuration and permission outcomes. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]

### UX Guardrails

- Advanced capability should remain approachable and not overwhelm users with hidden complexity. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges]
- Users should feel in control, not surprised by invisible AI or integration behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals]
- The difference between disallowed, unavailable, and partially available states must be understandable. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- The UI should remain calm and Apple-native, not like a dense admin console. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve understandable prompts, labels, hierarchy, and keyboard/focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Local-first and bounded-control semantics should remain intact even during failure or partial-availability states. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Permission and model-routing constraints must be enforced by actual system state, not just UI copy. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Users should be able to continue safe manual/local behavior where possible when advanced capabilities are limited. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- edge-state refinements across `Features/Settings/`, `Features/Agents/`, and any relevant Epic 5 output surfaces
- optional shared messaging primitives in `Core/SharedUI/` if genuinely cross-feature
- `Core/AIAgentRuntime/`, relevant integrations, and `Core/AuditTrust/` support for known limitation exposure
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for partial usability, denied/unavailable/invalid distinction, and safe continuation/exit behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for representative Epic 5 edge states on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for prompts, labels, messaging clarity, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the UI never claims a capability, permission, or readiness state beyond what the underlying runtime/integration data supports. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]

### Scope Boundaries / Anti-Drift

- Do not add new agent or AI features here.
- Do not collapse nuanced limitation states into generic error banners.
- Do not overcentralize all Epic 5 logic solely to standardize copy.
- Do not imply active capability when configuration is stale, invalid, or blocked.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Implementation-Considerations`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Feature-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Structure-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/5-6-model-selection-and-remote-dependency-clarity.md`
- `_bmad-output/implementation-artifacts/5-5-calendar-contacts-and-approved-tools.md`
- `_bmad-output/implementation-artifacts/5-4-helpful-automations-followups-tasks-summaries.md`
- `_bmad-output/implementation-artifacts/5-3-create-custom-agents.md`
- `_bmad-output/implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md`
- `_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Stories 5.1–5.6 used as Epic 5 continuity sources.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 5.7 as the Epic 5 hardening and edge-state story.
- Focused it on honest capability/permission/availability distinctions and safe continuation.
- Kept it as polish/recovery scope rather than feature expansion.

### File List

- `_bmad-output/implementation-artifacts/5-7-agent-and-automation-polish-recovery.md`
