# Story 3.2: Send email only with explicit user permission and clear confirmation

Status: ready-for-dev

## Story

As a user,
I want Ask Ernest to send email only when I explicitly choose to send it,
so that I can trust the product never acts on my behalf without clear permission.

## Acceptance Criteria

1. **Given** a user has a compose or reply draft open
   **When** they choose the send action
   **Then** the product treats the send as an explicit user-initiated action
   **And** no automatic send occurs without that deliberate choice.
2. **Given** a send is about to occur
   **When** the product presents the final send moment
   **Then** the user can clearly understand they are sending an email now
   **And** the interaction preserves the product’s trust-sensitive posture.
3. **Given** the user confirms or completes the explicit send action
   **When** sending succeeds
   **Then** the message is sent successfully through the appropriate provider path
   **And** the user receives clear, non-alarming confirmation.
4. **Given** the user does not complete the explicit send action
   **When** they cancel, dismiss, or back out of the final send moment
   **Then** the draft is not sent
   **And** the user remains able to continue editing or leave safely.
5. **Given** a send fails or cannot complete
   **When** the failure is shown
   **Then** the product provides explicit, recoverable, user-safe feedback
   **And** the user is not left uncertain whether the message was sent.
6. **Given** the product is used on iPhone and Mac
   **When** send actions and outcomes are presented
   **Then** both platforms preserve the same explicit-permission trust model
   **And** each uses native interaction patterns appropriate to the device.
7. **Given** accessibility is required
   **When** send confirmation and send-result states are implemented
   **Then** the flow supports readable hierarchy, VoiceOver clarity, focus order, and keyboard accessibility where relevant.
8. **Given** sending email is a trust-sensitive action
   **When** the send attempt is processed
   **Then** the action is recorded through the approved trust/audit boundaries
   **And** the implementation does not weaken the product’s explicit-permission guarantees.

## Tasks / Subtasks

- [ ] Build explicit send initiation and final-send interaction behavior (AC: 1, 2, 4, 6, 7)
  - [ ] Define the final send interaction so the user clearly understands the send moment.
  - [ ] Preserve platform-native behavior while keeping the trust model explicit.
  - [ ] Ensure cancel/dismiss/back-out paths never send the draft.
- [ ] Implement provider-safe send execution via approved boundaries (AC: 3, 8)
  - [ ] Route send execution through the correct provider-integrated path.
  - [ ] Keep UI layers provider-agnostic.
  - [ ] Ensure the send action remains user-initiated and not agent-triggered.
- [ ] Implement success confirmation and failure recovery (AC: 3, 5)
  - [ ] Show clear, calm success confirmation.
  - [ ] Show explicit failure states that remove ambiguity about send outcome.
  - [ ] Preserve retry/edit capability where appropriate after failure.
- [ ] Record trust-sensitive send attempts through audit/trust boundaries (AC: 8)
  - [ ] Emit or persist the send attempt/result using structured trust/audit mechanisms.
  - [ ] Maintain explicit-permission semantics in logging and event capture.
- [ ] Add tests for safe send behavior (AC: 1, 2, 3, 4, 5, 6, 7, 8)
  - [ ] Feature tests for send/cancel/failure state transitions.
  - [ ] UI tests for explicit send behavior on iPhone and Mac.
  - [ ] Accessibility checks for confirmation clarity, result messaging, and focus order.
  - [ ] Trust tests ensuring cancel/back-out never results in a send.

## Dev Notes

### Story Intent

This story is the core trust boundary for outbound email. The user must experience sending as explicit, unmistakable, and fully under their control. The implementation should make it impossible for normal compose/reply flows or future agent features to blur the line between suggestion and actual send.

### Relationship to Story 3.1

Story 3.1 established compose/reply entry and the editor shell. Story 3.2 should make that editor operational for the specific trust-sensitive act of sending, while preserving the product’s strongest promise: no email is ever sent without explicit permission.

### Relevant Requirements

- Epic 3 explicitly includes safe email work and covers FR44 and FR45. This story directly advances FR44: users can rely on Ask Ernest never sending email without explicit permission. [Source: _bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely]
- PRD states that no email may ever be sent without the user’s express permission. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints] [Source: _bmad-output/planning-artifacts/prd.md#Security]
- The product’s trust model depends on explicit permission boundaries and understandable recovery when something goes wrong. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Success] [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Architecture states the trust boundary as “no send or full delete happens without explicit permission,” and audit/trust systems must record trust-sensitive actions. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### Architecture Compliance

- Keep compose/send UI in `Features/Compose/` and route provider-specific send details through provider and domain boundaries rather than UI code. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain provider-agnostic feature logic; provider-specific mail delivery behavior belongs below `Core/ProviderSync` and provider integrations. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Use structured domain events and local-first audit/trust capture for send attempts/results. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns]
- Maintain feature-owned state and user-safe error handling. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Do not let future AI/runtime hooks bypass the explicit send boundary. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]

### UX Guardrails

- Sending must feel explicit and safe, never surprising. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response]
- Error feedback must be informative and helpful; success should be clear and affirming without becoming noisy. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The product should never feel dangerous. Trust must be earned through interaction. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Platform presentation should remain native to iPhone and Mac while preserving identical trust semantics. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Secure provider-backed send execution must respect token handling, secrets handling, and runtime trust boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]
- Failures must preserve recoverability and avoid ambiguity about whether a message was sent. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Audit logging must capture AI and user-directed trust-sensitive operations; sending is one of the highest-sensitivity user-directed actions. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Suggested File Targets

- `Features/Compose/SendActionController.swift` or equivalent send orchestration type
- `Features/Compose/` updates for send confirmation and result states
- provider/domain send integration through approved core/integration boundaries
- `Core/AuditTrust/` integration for send attempt/result capture
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for explicit send, cancel-before-send, failure ambiguity prevention, and success confirmation. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for send flow behavior on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for confirmation copy clarity, focus order, and result-state comprehension. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust-boundary tests ensuring no passive state transition, AI suggestion, dismissal, or background behavior can send email. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Scope Boundaries / Anti-Drift

- Do not implement AI-assisted draft generation here.
- Do not implement attachments here.
- Do not implement delete behavior here.
- Do not weaken the explicit send boundary by auto-sending from any shortcut, automation, or agent path.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Security`
- `_bmad-output/planning-artifacts/prd.md#Technical-Success`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Authentication--Security`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Desired-Emotional-Response`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy`
- `_bmad-output/implementation-artifacts/3-1-compose-and-reply-entry-surfaces.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 3.1 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 3.2 as the explicit-permission send boundary story for Epic 3.
- Kept provider-specific execution below feature boundaries and emphasized audit/trust capture.
- Deliberately excluded attachments, delete, and AI drafting for clean sequencing.

### File List

- `_bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md`
