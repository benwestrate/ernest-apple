# Story 3.4: Generate and review AI-assisted draft replies

Status: ready-for-dev

## Story

As a user,
I want Ask Ernest to generate a draft reply for an email,
so that I can respond faster while keeping full control over what gets sent.

## Acceptance Criteria

1. **Given** a user is viewing an email detail or reply surface
   **When** they request AI drafting assistance
   **Then** the product can generate a proposed reply draft for the current message context
   **And** the generated content appears inside a reviewable editing surface rather than being sent automatically.
2. **Given** AI drafting assistance is requested
   **When** the product determines whether local or remote AI is required
   **Then** the behavior respects the user’s configured AI processing mode and permission boundaries
   **And** remote processing is never used without explicit user allowance.
3. **Given** an AI-generated draft is produced
   **When** the user reviews it
   **Then** they can clearly distinguish AI-proposed content from their own confirmed send action
   **And** the product preserves the explicit-permission send boundary.
4. **Given** AI draft generation succeeds
   **When** the draft appears
   **Then** the user can revise, discard, or continue from the proposed draft
   **And** the experience remains understandable and trust-preserving.
5. **Given** AI draft generation cannot complete or is unavailable
   **When** the failure or limitation is shown
   **Then** the product provides explicit, calm, recoverable feedback
   **And** the user remains able to continue composing manually.
6. **Given** the product is used on iPhone and Mac
   **When** AI drafting is presented
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
7. **Given** accessibility is required
   **When** AI drafting controls, states, and result content are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, focus order, and keyboard accessibility where relevant.
8. **Given** AI draft generation is a trust-sensitive AI action
   **When** the action is requested and resolved
   **Then** the system records the action through approved trust/audit boundaries
   **And** the implementation preserves explainability and user control.

## Tasks / Subtasks

- [ ] Build AI draft generation entry points from email detail and/or reply surface (AC: 1, 4, 6, 7)
  - [ ] Add a clear user-invoked AI drafting control.
  - [ ] Keep invocation explicit and separate from send behavior.
  - [ ] Ensure platform-native presentation on iPhone and Mac.
- [ ] Implement AI mode and permission-aware draft orchestration (AC: 2, 5, 8)
  - [ ] Respect configured processing modes such as Local Only, Ask Every Time, or Remote Allowed.
  - [ ] Prevent remote AI use without explicit user allowance.
  - [ ] Route local and optional remote execution through approved architecture boundaries.
- [ ] Present AI-generated content in a reviewable editing surface (AC: 1, 3, 4, 7)
  - [ ] Insert or present generated draft content in a way the user can inspect and edit.
  - [ ] Preserve clear separation between generated text and actual send action.
  - [ ] Support discard/edit/continue behavior without ambiguity.
- [ ] Implement failure, unavailable, and limitation states (AC: 5)
  - [ ] Handle unavailable model/runtime cases with explicit, calm feedback.
  - [ ] Allow manual composition to continue even if AI drafting fails.
- [ ] Record AI drafting action through trust/audit boundaries (AC: 8)
  - [ ] Emit or persist structured records for draft generation request/outcome.
  - [ ] Preserve user-control semantics in the event model.
- [ ] Add tests for AI drafting behavior (AC: 1, 2, 3, 4, 5, 6, 7, 8)
  - [ ] Feature tests for AI mode handling, local-vs-remote gating, and fallback-to-manual behavior.
  - [ ] UI tests for AI draft request and review flow on iPhone and Mac.
  - [ ] Accessibility checks for control labeling, generated-content review, and focus order.

## Dev Notes

### Story Intent

This story should add AI assistance to reply drafting without weakening the product’s trust model. The user must explicitly ask for help, be able to inspect and edit the result, and remain in full control of whether anything is ultimately sent. AI must feel assistive, not agentic or automatic.

### Relationship to Earlier Epic 3 Stories

- Story 3.1 established compose/reply entry and editor shell.
- Story 3.2 established the explicit send boundary.
- Story 3.3 established attachments.
- Story 3.4 should add AI-assisted drafting inside that safe compose/reply workflow while preserving explicit send control and permission boundaries.

### Relevant Requirements

- Epic 3 directly covers FR22: users can receive AI-assisted draft replies for email. [Source: _bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely]
- PRD requires AI-assisted draft replies, local-first AI assistance, user choice over external AI usage, configurable processing modes, model control, premium remote AI options, and user understanding when a capability depends on remote processing. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- PRD technical constraints require that external AI usage be explicit opt-in before ever being enabled. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Architecture requires on-device-first agent execution with optional backend-assisted remote AI, provider-agnostic AI runtime behavior, and backend-mediated proxy routing for remote AI requests. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### Architecture Compliance

- Keep AI draft UI and editor integration in `Features/Compose/` and/or `Features/EmailDetail/` only for entry/presentation concerns; keep AI execution orchestration behind `Core/AIAgentRuntime/` and integrations. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain provider-agnostic AI runtime behavior operating on unified internal mail models. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Respect local-first execution with optional backend-assisted remote routing only where the user’s mode and permission allow it. [Source: _bmad-output/planning-artifacts/architecture.md#Frontend--Client-Architecture] [Source: _bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns]
- Record AI actions via local-first audit/trust capture with structured domain events. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Maintain feature-owned state and user-safe error handling. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- AI should feel useful and user-centric, but never opaque or dangerous. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- The user should feel helped, not managed; automation should reduce anxiety, not create it. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Feedback must be clear and helpful when AI is unavailable, remote-restricted, or fails. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The distinction between AI suggestion and actual send must remain obvious. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- Accessibility should preserve readable hierarchy, VoiceOver clarity, and keyboard-first usability where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- AI draft generation should use on-device models first where possible and optional remote routing only through approved backend proxy boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]
- Remote AI must never be used without explicit opt-in/allowance. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints] [Source: _bmad-output/planning-artifacts/prd.md#Security]
- Failure must preserve manual workflow continuity and avoid silent harmful behavior. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/Compose/AIDraftActionView.swift` or equivalent AI drafting control/presentation surface
- `Features/Compose/ComposeViewModel.swift` updates for generated-draft handling
- `Core/AIAgentRuntime/` integration point for reply-draft generation
- `Integrations/LocalModelHarness/` and optional `Integrations/RemoteAIProxyClient/` integration through approved boundaries
- `Core/AuditTrust/` integration for AI draft request/outcome capture
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for AI mode handling, local-only success, remote disallowance, and manual fallback continuity. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for AI draft request/review on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for control labeling, generated draft review, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust-boundary tests ensuring generated drafts are never sent automatically and remain editable/discardable by the user. [Source: _bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md]

### Scope Boundaries / Anti-Drift

- Do not implement agent-authored autonomous sending here.
- Do not bypass configured AI mode or permission rules.
- Do not broaden this into full agent customization or model-management UI.
- Do not blur AI-generated text with user-confirmed send behavior.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely`
- `_bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Security`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Frontend--Client-Architecture`
- `_bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/3-3-file-and-photo-attachments.md`
- `_bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 3.3 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 3.4 for AI-assisted draft replies with explicit user invocation and review.
- Preserved local-first AI posture, remote opt-in boundaries, and explicit send separation.
- Kept model-management and deeper agent configuration out of scope.

### File List

- `_bmad-output/implementation-artifacts/3-4-ai-assisted-draft-replies.md`
