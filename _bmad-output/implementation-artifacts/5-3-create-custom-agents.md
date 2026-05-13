# Story 5.3: Create a custom agent for a category of email

Status: ready-for-dev

## Story

As a user,
I want to create a custom agent for a specific category of email,
so that Ernest can help me handle workflows that matter to me personally.

## Acceptance Criteria

1. **Given** the user opens the agent configuration area
   **When** they choose to create a custom agent
   **Then** the product provides a clear custom-agent creation flow
   **And** the user can understand what the new agent is for without technical expertise.
2. **Given** the user is creating a custom agent
   **When** they define its purpose or category focus
   **Then** the product allows them to name or frame the agent in understandable terms
   **And** the resulting setup stays within the product’s bounded-agent model.
3. **Given** the user configures a custom agent
   **When** they choose what the agent may do
   **Then** the product allows configuration of supported bounded actions only
   **And** unsupported or unsafe capabilities cannot be silently enabled.
4. **Given** the user completes custom-agent creation
   **When** the configuration is saved
   **Then** the custom agent persists and becomes available to relevant product flows
   **And** the user can still understand what the agent is intended to do and what actions it may take.
5. **Given** the user abandons or cannot complete custom-agent creation
   **When** the flow is interrupted, invalid, or limited
   **Then** the product provides clear, recoverable feedback
   **And** the user is not left uncertain about whether the agent exists or what state it is in.
6. **Given** the product is used on iPhone and Mac
   **When** custom-agent creation and editing are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
7. **Given** accessibility is required
   **When** custom-agent creation controls and states are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
8. **Given** custom-agent creation changes what Ernest may do on the user’s behalf
   **When** the user creates or edits a custom agent
   **Then** the resulting configuration remains grounded in approved trust/audit boundaries
   **And** the implementation preserves explicit user control over bounded automation.

## Tasks / Subtasks

- [ ] Build custom-agent creation entry and flow (AC: 1, 2, 5, 6, 7)
  - [ ] Provide a clear entry point from the agents configuration area.
  - [ ] Present an understandable creation flow that explains what a custom agent is for.
  - [ ] Preserve safe cancellation and abandonment behavior.
- [ ] Implement custom-agent identity and purpose configuration (AC: 2, 4, 6, 7)
  - [ ] Allow users to define the agent’s name or category focus in understandable terms.
  - [ ] Keep the configuration grounded in bounded-agent semantics rather than free-form programming.
- [ ] Implement bounded-action configuration for custom agents (AC: 3, 4, 8)
  - [ ] Present supported action choices clearly.
  - [ ] Prevent unsupported or unsafe capabilities from being enabled.
  - [ ] Ensure the resulting configuration remains understandable after save.
- [ ] Persist and expose custom-agent state to relevant flows (AC: 4, 8)
  - [ ] Save custom-agent definitions coherently.
  - [ ] Make the created agent available to the product in approved ways.
  - [ ] Record meaningful create/edit actions through trust/audit boundaries.
- [ ] Add tests for custom-agent behavior (AC: 1, 2, 3, 4, 5, 6, 7, 8)
  - [ ] Feature tests for creation, persistence, bounded-action enforcement, and abandonment recovery.
  - [ ] UI tests for custom-agent creation/editing on iPhone and Mac.
  - [ ] Accessibility checks for labels, navigation, and focus behavior.

## Dev Notes

### Story Intent

This story should let users create their own bounded agents without turning Ask Ernest into a programming environment. The user should be able to define an agent’s purpose and allowed actions in natural, understandable terms while remaining inside the product’s trust model. The setup should feel powerful but still safe.

### Relationship to Earlier Work

- Story 5.1 established AI mode and remote-processing controls.
- Story 5.2 established customization of predefined agents and bounded actions.
- Story 5.3 extends that control model into user-created custom agents.

### Relevant Requirements

- FR31: users can create custom agents for specific categories of email. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- FR32: users can define what actions an agent is allowed to take for a category of email. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- FR33–FR40 define the supported action space that may be exposed through bounded configuration. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- PRD innovation and trust model emphasize bounded user-defined agents with explicit trust controls and auditability. [Source: _bmad-output/planning-artifacts/prd.md#Innovation--Novel-Patterns]
- Architecture identifies bounded agent permissions and action safety as key cross-cutting concerns. [Source: _bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified]

### Architecture Compliance

- Put custom-agent creation UI in `Features/Agents/`, alongside predefined-agent management, while keeping underlying configuration/state behind approved runtime/domain boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Do not treat custom-agent creation as free-form scripting; keep configuration structured and bounded. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain feature-owned state and unidirectional flow for agent creation/editing. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Record create/edit changes through local-first audit/trust boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Keep user-facing descriptions friendly while preserving technical boundaries internally. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- Users should not be overwhelmed by AI complexity or configuration fatigue. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges]
- Advanced capability should be introduced progressively and intentionally. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns]
- Trust comes from clear permissions, predictable behavior, and visible control. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- The UI should remain calm and Apple-native rather than rule-engine heavy. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve readable hierarchy, understandable labels, and keyboard/focus clarity where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Custom-agent definitions must integrate with local-first persistence and runtime consumption paths. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Agent behavior must remain bounded and must not cross trust boundaries such as sending email without explicit permission. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Creation abandonment or invalid configuration must not leave ambiguous partially active agents behind. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/Agents/CreateCustomAgentView.swift`
- `Features/Agents/CustomAgentDetailView.swift` or equivalent edit surface
- `Features/Agents/AgentsViewModel.swift` or equivalent feature-state updates
- `Core/AIAgentRuntime/` integration for runtime-recognized custom-agent definitions
- `Core/AuditTrust/` integration for custom-agent create/edit event capture
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for custom-agent creation, persistence, bounded-action enforcement, and abandonment safety. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for custom-agent creation/editing on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for form labels, navigation, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring unsupported or unsafe capabilities cannot be silently configured into active agents. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Scope Boundaries / Anti-Drift

- Do not implement full natural-language agent programming here.
- Do not expose low-level runtime internals or model wiring in the user-facing creation flow.
- Do not blur the distinction between creating an agent and granting explicit send/delete permissions.
- Do not expand into external-tool setup details here.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Agent-Workflows`
- `_bmad-output/planning-artifacts/prd.md#Innovation--Novel-Patterns`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 5.2 used as predefined-agent continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 5.3 for bounded custom-agent creation.
- Preserved structured, safe configuration semantics instead of free-form programming.
- Kept external-tool setup and model wiring details out of scope for later stories.

### File List

- `_bmad-output/implementation-artifacts/5-3-create-custom-agents.md`
