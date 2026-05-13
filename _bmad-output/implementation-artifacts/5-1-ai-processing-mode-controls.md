# Story 5.1: Choose how Ernest uses local and remote AI for assistance

Status: ready-for-dev

## Story

As a user,
I want to control whether Ernest uses local AI only, asks me each time, or allows approved remote AI,
so that I can balance privacy, trust, and capability in a way that fits my preferences.

## Acceptance Criteria

1. **Given** a user opens the relevant AI settings or control surface
   **When** they review AI processing options
   **Then** the product presents clear modes such as Local Only, Ask Every Time, and Remote Allowed
   **And** the differences between those modes are understandable without technical expertise.
2. **Given** the user selects a processing mode
   **When** the selection is saved
   **Then** the product applies that mode consistently to relevant AI assistance flows
   **And** the selected mode remains visible and understandable to the user.
3. **Given** a user has not allowed remote AI use
   **When** a feature would require remote AI to proceed
   **Then** the product does not use remote processing automatically
   **And** it respects the selected mode and permission boundaries.
4. **Given** the user chooses Ask Every Time
   **When** a relevant AI flow would require remote processing
   **Then** the product explicitly asks before using remote AI
   **And** the user can continue, decline, or fall back safely where applicable.
5. **Given** the user chooses Remote Allowed
   **When** a relevant AI flow needs approved remote processing
   **Then** the product may use that approved remote path within the configured trust boundaries
   **And** the user is still able to understand that remote AI dependence exists.
6. **Given** the product is used on iPhone and Mac
   **When** AI processing controls and prompts are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
7. **Given** accessibility is required
   **When** AI mode controls, prompts, and status messaging are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
8. **Given** AI mode configuration is a trust-sensitive preference
   **When** the user changes or uses it
   **Then** the resulting state and important AI-processing decisions remain grounded in approved trust/audit boundaries
   **And** the implementation preserves explicit user control over remote usage.

## Tasks / Subtasks

- [ ] Build AI processing mode settings surface and state (AC: 1, 2, 6, 7)
  - [ ] Present Local Only, Ask Every Time, and Remote Allowed clearly.
  - [ ] Show understandable descriptions of each mode.
  - [ ] Persist and surface the selected mode coherently on iPhone and Mac.
- [ ] Integrate mode enforcement into relevant AI assistance flows (AC: 2, 3, 4, 5, 8)
  - [ ] Ensure remote AI never runs automatically when disallowed.
  - [ ] Ensure Ask Every Time prompts before remote use.
  - [ ] Ensure Remote Allowed still preserves explicit dependency clarity.
- [ ] Implement remote-use prompts and safe fallback behavior (AC: 3, 4, 5, 6, 7)
  - [ ] Provide explicit prompt UX where Ask Every Time applies.
  - [ ] Preserve safe decline paths and manual/local fallback where possible.
  - [ ] Keep prompt language trust-preserving and understandable.
- [ ] Connect AI mode changes and remote-use decisions to approved trust/audit boundaries (AC: 8)
  - [ ] Record meaningful mode changes and remote-use decisions through approved mechanisms.
  - [ ] Preserve user-control semantics in event capture.
- [ ] Add tests for AI mode behavior (AC: 1, 2, 3, 4, 5, 6, 7, 8)
  - [ ] Feature tests for mode persistence, enforcement, prompt behavior, and decline/fallback handling.
  - [ ] UI tests for settings controls and remote-use prompts on iPhone and Mac.
  - [ ] Accessibility checks for mode labels, prompt clarity, and focus behavior.

## Dev Notes

### Story Intent

This story establishes the core trust and permission model for Epic 5. Before users configure agents or enable richer automation, they need clear control over whether Ernest stays local, asks before using remote AI, or can use approved remote AI automatically within the configured boundaries. The UX should make this feel like privacy and trust control, not infrastructure tuning.

### Relationship to Earlier Work

- Epic 3 introduced AI-assisted drafting with local-vs-remote guardrails.
- Epic 5.1 should generalize that control model into a clear user-facing AI processing preference system used across relevant assistance flows.
- Later Epic 5 stories should build on this foundation rather than inventing separate AI-permission models.

### Relevant Requirements

- FR23: users can use Ask Ernest with local-first AI assistance. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- FR24: users can choose whether external AI models are allowed for their account or workflow. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- FR25: users can set AI processing preferences such as Local Only, Ask Every Time, or Remote Allowed. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- FR28: users can understand when an AI capability depends on remote processing. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- PRD technical constraints require that external AI usage must be explicit opt-in before ever being enabled. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Architecture requires on-device-first execution with optional backend-assisted remote AI tasks and backend-mediated proxy routing. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]

### Architecture Compliance

- Put user-facing mode controls in `Features/Settings/` or the most relevant user preference surface; do not scatter AI-mode ownership across multiple features. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Keep AI execution enforcement behind `Core/AIAgentRuntime/` and approved integrations rather than UI-only checks. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain local-first behavior and backend-mediated remote routing only through approved boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Frontend--Client-Architecture] [Source: _bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns]
- Record meaningful preference changes and remote-use decisions through local-first audit/trust capture. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Keep user-facing copy friendly and technical detail separated into logs or internal records. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- The difference between local and remote AI should remain understandable to the user. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Architecture-Considerations]
- Remote dependence should be explicit rather than hidden. [Source: _bmad-output/planning-artifacts/prd.md#Implementation-Considerations]
- Trust depends on permission clarity and predictable behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- The UI should feel calm and empowering rather than forcing users to understand infrastructure details. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision]
- Accessibility must preserve readable hierarchy, prompt clarity, and keyboard-friendly interaction where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Local-first AI should remain the default posture; remote AI use must be explicitly controlled and mediated. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]
- Ask Every Time requires explicit gating at the moment a relevant flow would cross into remote processing. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- Declining remote AI should not break the broader manual workflow where a non-remote path is possible. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/Settings/AIProcessingModeView.swift` or equivalent settings UI
- `Features/Settings/AIProcessingModeViewModel.swift` or equivalent state type
- `Core/AIAgentRuntime/` integration for mode enforcement
- `Core/AuditTrust/` integration for preference-change and remote-use decision capture
- optional prompt presentation primitives in relevant feature surfaces for Ask Every Time flows
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for mode persistence, local-only enforcement, ask-every-time prompting, and remote-allowed behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for settings and remote-use prompts on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for mode descriptions, prompt labels, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring remote AI cannot run when the user has not allowed it. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Scope Boundaries / Anti-Drift

- Do not implement full model-selection UI here.
- Do not build full agent customization here.
- Do not duplicate AI-mode enforcement logic in each feature; centralize enforcement behind approved boundaries.
- Do not obscure the remote/local distinction with overly simplified copy.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Technical-Architecture-Considerations`
- `_bmad-output/planning-artifacts/prd.md#Implementation-Considerations`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Frontend--Client-Architecture`
- `_bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/3-4-ai-assisted-draft-replies.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 3.4 used as AI mode continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 5.1 as the permission and control foundation for Epic 5.
- Centered it on Local Only / Ask Every Time / Remote Allowed behavior.
- Kept model selection and deeper agent customization out of scope for later stories.

### File List

- `_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md`
