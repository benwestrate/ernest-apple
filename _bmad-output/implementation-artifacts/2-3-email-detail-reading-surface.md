# Story 2.3: Open and read an email detail view on iPhone and Mac

Status: ready-for-dev

## Story

As a user,
I want to open an email from a triage category and read it in a clear detail view,
so that I can understand the message content and decide what to do next without leaving the triage workflow.

## Acceptance Criteria

1. **Given** a user is viewing a category email list
   **When** they select an email
   **Then** the product opens that email in a detail view on iPhone or in the appropriate detail pane/workspace on Mac
   **And** the transition feels native to the current platform.
2. **Given** an email detail view is displayed
   **When** the message content is rendered
   **Then** the user can read the email body and core metadata clearly
   **And** any attachments are presented in a readable, understandable way.
3. **Given** an email detail view is displayed
   **When** the user reviews the screen
   **Then** the product preserves the surrounding triage context
   **And** the user can still understand the category the email came from.
4. **Given** an email detail view is displayed
   **When** the message belongs to a trust-sensitive triage flow
   **Then** the UI includes a visible “Why this is here” explanation surface
   **And** it preserves the product’s explainable, trust-first posture.
5. **Given** the message content or attachments are loading, unavailable, or recoverably failed
   **When** the detail view is shown
   **Then** the product provides explicit loading, empty, or error states
   **And** those states are understandable, calm, and recoverable.
6. **Given** the email detail view is used on iPhone and Mac
   **When** the interface is rendered on each platform
   **Then** the information hierarchy remains coherent across both
   **And** each platform uses native presentation appropriate to its interaction model.
7. **Given** accessibility is required
   **When** the detail surface is implemented
   **Then** readable hierarchy, VoiceOver support, color-independent meaning, and keyboard accessibility where relevant are preserved.

## Tasks / Subtasks

- [ ] Build email detail feature state and routing from category detail selection (AC: 1, 3, 6)
  - [ ] Define feature-owned selected-email state.
  - [ ] Support native push/detail navigation on iPhone and detail-pane or workspace update behavior on Mac.
  - [ ] Preserve the originating category context in navigation state.
- [ ] Build email detail presentation (AC: 2, 3, 6, 7)
  - [ ] Render readable message body and core metadata from unified internal mail models.
  - [ ] Present attachments in a readable, understandable way without implementing full attachment workflows beyond this story.
  - [ ] Ensure platform-appropriate hierarchy and reading comfort.
- [ ] Add trust explanation surface (AC: 4)
  - [ ] Provide a visible “Why this is here” affordance or section tied to the selected message.
  - [ ] Keep explanation copy understandable and aligned with trust-first UX.
- [ ] Implement loading, unavailable, and recoverable error states (AC: 5)
  - [ ] Use skeletons or inline progress for normal loading.
  - [ ] Show calm, user-safe feedback for unavailable content or attachment issues.
  - [ ] Avoid raw technical error leakage.
- [ ] Add tests for email detail behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for selected-email state, category-context preservation, and explanation-surface presence.
  - [ ] UI tests for opening message detail on iPhone and Mac.
  - [ ] Accessibility checks for readable hierarchy, VoiceOver labels, and keyboard behavior where relevant.

## Dev Notes

### Story Intent

This story should establish the read-focused email detail surface inside the triage workflow. The user should be able to open a message, read it clearly, understand why it is in its current triage context, and stay oriented. Do not absorb reply/compose actions or recategorization controls into this story.

### Relationship to Earlier Epic 2 Stories

- Story 2.1 established the dashboard summary surface.
- Story 2.2 established category drill-in and category email lists.
- Story 2.3 should build directly on 2.2 by turning list selection into an email reading surface while preserving category context and trust explanations.

### Relevant Requirements

- This story advances FR6 directly by enabling users to view email within Ask Ernest as a full email client, while also supporting the broader triage requirements FR10–FR17 through context-preserving reading. [Source: _bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management] [Source: _bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage]
- UX requires the iPhone email detail screen to include readable message content, attachment presentation, a “Why this is here” trust explanation surface, a primary reply action, and a secondary recategorization action. For this story, implement the reading surface and trust explanation; later stories can take the action controls further. [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- UX flow guidance says the detail view is the main action surface once a user selects an email from the grouped summary or category list. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Summary--Section--Email-Action]
- Architecture maps email reading and reply actions to `Features/EmailDetail`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]

### Architecture Compliance

- Put email-detail UI and state in `Features/EmailDetail/`; keep category-list concerns in `Features/CategoryDetail/` and summary concerns in `Features/TriageDashboard/`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Maintain feature-owned state and unidirectional data flow. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Consume only unified internal mail models; do not expose provider payloads directly in UI. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve user-safe errors and structured technical logging separation. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Prefer skeleton and inline loading states rather than blocking modals for normal read/loading flows. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Follow naming rules: PascalCase for Swift files/types, camelCase for fields and properties. [Source: _bmad-output/planning-artifacts/architecture.md#Naming-Patterns]

### UX Guardrails

- The detail view should feel calm, Apple-native, and reading-oriented, not cluttered or over-automated. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision]
- Preserve triage context so the user understands how the message fits into the current category and “what matters first” mental model. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Journey-Patterns]
- “Why this is here” is a trust surface, not decorative copy. It must reinforce explainability and user confidence. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- On iPhone, opening email should move naturally into a detail view. On Mac, it should support split-view style interaction. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns]
- Accessibility must remain first-class: readable typography, hierarchy, VoiceOver comprehensibility, keyboard accessibility on Mac, and reduced-motion awareness. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- The app stack is native Swift + SwiftUI + SwiftData for iPhone and Mac. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Email detail data should come from the local-first canonical mail store and unified internal mail model. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Offline usefulness matters: previously synced email content should remain readable when connectivity is unavailable. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode]
- Reliability and trust require that failure states avoid silent harmful behavior and preserve recoverability. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Security posture requires that stored email remain encrypted at rest and only be decrypted at runtime within the client. Story implementation should not violate that boundary. [Source: _bmad-output/planning-artifacts/prd.md#Security] [Source: _bmad-output/planning-artifacts/architecture.md#Authentication--Security]

### Suggested File Targets

- `Features/EmailDetail/EmailDetailView.swift`
- `Features/EmailDetail/EmailDetailViewModel.swift` or equivalent feature-state type
- `Features/EmailDetail/WhyThisIsHereView.swift` or equivalent explanation component if not reused from shared trust surfaces
- tests in feature-focused test structure aligned with project architecture

### Testing Requirements

- Add feature tests for selected-email state, category-context preservation, and explanation presence. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for opening email detail from a category list on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, reading hierarchy, and keyboard behavior where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not implement reply composition flows here.
- Do not implement recategorization interactions here.
- Do not implement attachment sending or advanced attachment workflows here.
- Do not bypass the unified internal mail model or encryption/runtime-decryption boundaries.

### Project Structure Notes

- Align with the documented feature-first target structure even if the repo is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management`
- `_bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/prd.md#Security`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Authentication--Security`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Summary--Section--Email-Action`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/2-2-category-detail-and-drill-in.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 2.2 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 2.3 as the next Epic 2 slice for email reading and trust explanation surfaces.
- Kept reply and recategorization out of scope to preserve independent story sizing.
- Preserved category context and local-first trust constraints as primary implementation guardrails.

### File List

- `_bmad-output/implementation-artifacts/2-3-email-detail-reading-surface.md`
