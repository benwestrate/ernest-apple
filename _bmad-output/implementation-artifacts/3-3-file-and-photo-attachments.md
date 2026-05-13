# Story 3.3: Attach files and photos while composing or replying

Status: ready-for-dev

## Story

As a user,
I want to attach files or photos to an outgoing email,
so that I can complete normal email work from within Ask Ernest.

## Acceptance Criteria

1. **Given** a user has a compose or reply draft open
   **When** they choose to add an attachment
   **Then** the product allows them to add a file or photo using native platform-appropriate selection flows
   **And** the experience remains inside Ask Ernest’s compose workflow.
2. **Given** a user selects a valid file or photo
   **When** the selection completes
   **Then** the attachment appears clearly in the compose or reply surface
   **And** the user can understand what will be sent.
3. **Given** the user has not yet granted access to files or photos
   **When** they attempt to attach one
   **Then** the product requests permission just in time where required
   **And** the request is limited to the user action that triggered it.
4. **Given** the user denies or cannot grant the required access
   **When** the attachment flow cannot continue
   **Then** the product shows explicit, recoverable, user-safe feedback
   **And** the user remains able to continue drafting without losing the draft.
5. **Given** an attachment has been added to a draft
   **When** the user reviews the compose or reply surface
   **Then** the attachment state is understandable and coherent on iPhone and Mac
   **And** the user can continue editing normally.
6. **Given** accessibility is required
   **When** attachment controls and attachment state are implemented
   **Then** they support readable labels, VoiceOver clarity, focus order, and keyboard accessibility where relevant.
7. **Given** the user later sends the draft through the explicit-permission send flow
   **When** the send executes successfully
   **Then** the selected attachments are included in the outbound message through the approved provider path
   **And** the attachment handling does not weaken the product’s trust posture.

## Tasks / Subtasks

- [ ] Build file/photo attachment entry points from compose and reply (AC: 1, 3, 5, 6)
  - [ ] Add native attachment entry controls to compose and reply surfaces.
  - [ ] Use platform-appropriate file and photo selection flows.
  - [ ] Keep the user in an understandable drafting context.
- [ ] Implement attachment state presentation inside the editor (AC: 2, 5, 6)
  - [ ] Show selected attachment items clearly in compose/reply.
  - [ ] Ensure attachment labels and state are understandable and accessible.
  - [ ] Preserve normal draft editing after attachment selection.
- [ ] Implement just-in-time permission handling (AC: 3, 4)
  - [ ] Request Files or Photos access only when user action requires it.
  - [ ] Handle denied/unavailable permission states with recoverable feedback.
  - [ ] Ensure draft continuity if attachment selection cannot proceed.
- [ ] Integrate attachments into outbound draft/send preparation (AC: 7)
  - [ ] Carry attachment state through approved compose/send boundaries.
  - [ ] Ensure provider execution remains below feature-layer boundaries.
  - [ ] Preserve trust and explicit send semantics from Story 3.2.
- [ ] Add tests for attachment flow behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for attachment state, denied-permission recovery, and draft continuity.
  - [ ] UI tests for file/photo selection entry points on iPhone and Mac.
  - [ ] Accessibility checks for labels, focus order, and keyboard behavior where relevant.

## Dev Notes

### Story Intent

This story should add a normal, user-expected email capability without disrupting the trust-sensitive compose flow. Attachments must feel native, readable, and recoverable when permissions or selection fail. Keep the implementation focused on adding files/photos to the draft and carrying them into the outbound message path.

### Relationship to Earlier Epic 3 Stories

- Story 3.1 established compose/reply entry and editor shell.
- Story 3.2 established the explicit-permission send boundary.
- Story 3.3 should extend the compose workflow with attachments while preserving permission clarity and send trust boundaries.

### Relevant Requirements

- Epic 3 covers FR8 and FR9 directly through attachment support. [Source: _bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely]
- PRD requires that users can attach files and attach photos to outgoing email. [Source: _bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management]
- PRD device-permission rules require Files access only when the user chooses to attach documents and Photos access only when the user chooses to attach photos. This implies just-in-time permission requests. [Source: _bmad-output/planning-artifacts/prd.md#Device-Permissions]
- Architecture emphasizes just-in-time permissions as part of the trust posture and Apple-native implementation. [Source: _bmad-output/planning-artifacts/architecture.md#Technical-Constraints--Dependencies]

### Architecture Compliance

- Keep attachment UI and editor-state behavior in `Features/Compose/`; do not embed provider-specific attachment handling into UI layers. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Route actual provider send/attachment packaging behavior through provider and domain boundaries below the feature layer. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain feature-owned state, unidirectional data flow, and user-safe error messaging. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Preserve the product’s permission-minimization posture; no broad upfront access collection. [Source: _bmad-output/planning-artifacts/prd.md#Implementation-Considerations]

### UX Guardrails

- Attachment actions should feel native to iPhone and Mac and stay within the calm compose workflow. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Platform-Strategy]
- Permission prompts should feel understandable and tied to the user’s immediate intent. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- Error feedback should be helpful and recoverable, while drafting continuity is preserved. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Accessibility should include readable hierarchy, VoiceOver support, and keyboard-first usability where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Attachment selection should use Apple-native platform mechanisms and fit the just-in-time permission model. [Source: _bmad-output/planning-artifacts/prd.md#Device-Permissions]
- Send behavior remains governed by Story 3.2’s explicit-permission boundary; attachments should participate in send only through that trusted path. [Source: _bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md]
- Draft continuity matters: a failed permission or attachment attempt must not cause the user to lose compose state. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/Compose/AttachmentPickerCoordinator.swift` or equivalent
- `Features/Compose/AttachmentListView.swift` or equivalent editor attachment UI
- compose editor state updates for attachment tracking
- provider/domain integration below feature layer for outbound attachment packaging
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for attachment selection state, denied-permission recovery, and draft continuity. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for file and photo attachment flows on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, attachment-state comprehension, and keyboard/focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not implement AI drafting here.
- Do not broaden permission scope beyond user-triggered file/photo selection.
- Do not bypass the explicit send boundary.
- Do not overcomplicate attachment management with advanced preview or storage features beyond what is needed for normal outgoing email composition.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely`
- `_bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management`
- `_bmad-output/planning-artifacts/prd.md#Device-Permissions`
- `_bmad-output/planning-artifacts/prd.md#Implementation-Considerations`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Technical-Constraints--Dependencies`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Platform-Strategy`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/3-2-safe-send-with-explicit-permission.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 3.2 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 3.3 for file and photo attachments in compose/reply.
- Preserved just-in-time permission boundaries and explicit-send trust semantics.
- Kept advanced attachment management and AI features out of scope.

### File List

- `_bmad-output/implementation-artifacts/3-3-file-and-photo-attachments.md`
