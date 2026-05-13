# Story 5.5: Connect calendar, contacts, and approved external tools for bounded assistance

Status: ready-for-dev

## Story

As a user,
I want Ernest to use calendar, contacts, and approved external tools when I allow them,
so that helpful automations can become more context-aware without giving up control.

## Acceptance Criteria

1. **Given** the user opens the relevant settings or integration surface
   **When** available contextual integrations are shown
   **Then** the product presents calendar, contacts, and approved external-tool options clearly
   **And** the user can understand what each one is for without technical expertise.
2. **Given** the user chooses to enable calendar or contacts assistance
   **When** access is required
   **Then** the product requests permission just in time and in a bounded way
   **And** the user can understand why the access is being requested.
3. **Given** the user grants calendar or contacts access
   **When** approved agent or AI flows use that context
   **Then** the resulting assistance remains within the product’s bounded-agent trust model
   **And** the user retains clear control over what was enabled.
4. **Given** the user reviews approved external-tool options
   **When** they enable or use a supported tool path
   **Then** the product only allows explicitly approved external-tool integrations
   **And** unsupported or unapproved tool behaviors cannot be silently enabled.
5. **Given** the user denies, revokes, or cannot complete required integration permissions
   **When** the related flow is limited
   **Then** the product provides explicit, recoverable, user-safe feedback
   **And** the user remains able to continue without losing unrelated product functionality.
6. **Given** the product is used on iPhone and Mac
   **When** integration settings, permission prompts, and bounded tool usage are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
7. **Given** accessibility is required
   **When** integration controls, prompts, and states are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
8. **Given** integrations change what contextual information or approved tools Ernest may use
   **When** those configurations are changed or used
   **Then** the resulting state remains grounded in approved trust/audit boundaries
   **And** the implementation preserves explicit user control, bounded access, and transparency.

## Tasks / Subtasks

- [ ] Build integration settings and discovery surface (AC: 1, 6, 7)
  - [ ] Present calendar, contacts, and approved external-tool options clearly.
  - [ ] Explain the purpose of each integration in user-safe language.
  - [ ] Preserve calm, native settings behavior on iPhone and Mac.
- [ ] Implement just-in-time calendar and contacts permission flows (AC: 2, 3, 5, 8)
  - [ ] Request permissions only when the user enables or uses the relevant capability.
  - [ ] Explain why access is needed.
  - [ ] Handle denied or revoked access with recoverable feedback.
- [ ] Implement bounded approved-tool configuration and usage controls (AC: 4, 5, 8)
  - [ ] Restrict tool configuration to explicitly approved external-tool paths.
  - [ ] Prevent unsupported or unapproved tool behaviors from being enabled.
  - [ ] Preserve safe fallback if a tool path cannot be used.
- [ ] Connect integration state to approved runtime and trust/audit boundaries (AC: 3, 4, 8)
  - [ ] Ensure relevant agent/AI flows consume granted context only through approved boundaries.
  - [ ] Record meaningful integration enable/disable/use decisions through trust/audit mechanisms.
- [ ] Add tests for integration behavior (AC: 1, 2, 3, 4, 5, 6, 7, 8)
  - [ ] Feature tests for permission gating, allowed-tool restrictions, and recovery behavior.
  - [ ] UI tests for settings and permission prompts on iPhone and Mac.
  - [ ] Accessibility checks for labels, prompts, and focus behavior.

## Dev Notes

### Story Intent

This story should expand Ernest’s contextual usefulness without weakening the trust model. Calendar, contacts, and approved external tools should only come into play when the user explicitly enables them, and each integration should feel bounded, understandable, and reversible.

### Relationship to Earlier Work

- Story 5.1 established AI mode and remote-processing controls.
- Stories 5.2 and 5.3 established bounded agent configuration.
- Story 5.4 established helpful but advisory automation outputs.
- Story 5.5 should extend those capabilities with explicit contextual integrations under the same bounded-control model.

### Relevant Requirements

- FR36: users can configure agents to suggest calendar actions. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- FR40: users can configure agents to call approved external tools. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- FR49: users can connect calendar integrations to Ask Ernest. [Source: _bmad-output/planning-artifacts/prd.md#Integrations--Assistance-Context]
- FR50: users can allow Ask Ernest to use calendar access for calendar-related assistance. [Source: _bmad-output/planning-artifacts/prd.md#Integrations--Assistance-Context]
- FR51: users can allow Ask Ernest to use contact information for contact-aware assistance. [Source: _bmad-output/planning-artifacts/prd.md#Integrations--Assistance-Context]
- FR52: users can use external tools approved by the product and enabled by the user. [Source: _bmad-output/planning-artifacts/prd.md#Integrations--Assistance-Context]
- FR53: users can use Notion or similar external knowledge tools if enabled in future supported integrations. [Source: _bmad-output/planning-artifacts/prd.md#Integrations--Assistance-Context]
- PRD device-permission rules require just-in-time Calendar and Contacts access for relevant assistance. [Source: _bmad-output/planning-artifacts/prd.md#Device-Permissions]

### Architecture Compliance

- Put user-facing integration controls in `Features/Settings/` and/or `Features/Agents/` depending on where the configuration is surfaced, while keeping actual integration logic inside the dedicated integration boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]
- Use `Integrations/CalendarIntegration/` and `Integrations/ContactsIntegration/` for platform-specific integration details, not feature UI code. [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]
- Keep approved external-tool behavior bounded and routed through approved runtime/integration contracts. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve feature-owned state, unidirectional flow, and user-safe error handling. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Record meaningful enable/disable/use decisions through local-first trust/audit capture. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]

### UX Guardrails

- Access requests should be understandable and tied to immediate user intent. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- Users should feel in control of optional capabilities and not surprised by background access. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals]
- Advanced capabilities should appear progressively and clearly. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns]
- The product should remain calm and Apple-native rather than presenting a complex integrations console. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve readable hierarchy, prompt clarity, and keyboard/focus support where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Permissions should be just in time, not broadly pre-collected. [Source: _bmad-output/planning-artifacts/prd.md#Device-Permissions]
- External-tool usage must remain approved, bounded, and explicitly enabled by the user. [Source: _bmad-output/planning-artifacts/prd.md#Integrations--Assistance-Context]
- Failures or denials must preserve unrelated product continuity. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/Settings/IntegrationsView.swift` or equivalent integration settings surface
- `Features/Settings/IntegrationDetailView.swift` or equivalent per-integration configuration surface
- integration hooks in `Features/Agents/` where agent-specific capability enabling is needed
- `Integrations/CalendarIntegration/` and `Integrations/ContactsIntegration/` updates
- approved-tool routing integration through approved runtime/integration boundaries
- `Core/AuditTrust/` integration for enable/disable/use event capture
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for permission gating, approved-tool restriction, and denial/revocation recovery behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for settings/integration prompts on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, permission explanations, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring unapproved or ungranted integrations cannot be used implicitly. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Scope Boundaries / Anti-Drift

- Do not implement full external-tool marketplace behavior here.
- Do not allow implicit or background enablement of calendar/contacts/tool access.
- Do not blur the distinction between suggesting an action and executing it.
- Do not broaden into deep Notion-specific or future integration setup beyond approved MVP-aligned paths.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Agent-Workflows`
- `_bmad-output/planning-artifacts/prd.md#Integrations--Assistance-Context`
- `_bmad-output/planning-artifacts/prd.md#Device-Permissions`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/5-4-helpful-automations-followups-tasks-summaries.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 5.4 used as contextual-automation continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 5.5 for calendar, contacts, and approved external-tool integrations.
- Preserved just-in-time permissions, bounded access, and explicit enablement semantics.
- Kept broader marketplace/future-integration expansion out of scope.

### File List

- `_bmad-output/implementation-artifacts/5-5-calendar-contacts-and-approved-tools.md`
