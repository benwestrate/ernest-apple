# Story 3.1: Open compose and reply surfaces from triage and email detail

Status: ready-for-dev

## Story

As a user,
I want to start composing a new email or replying to an existing one from within Ask Ernest,
so that I can act on email without leaving the product’s triage workflow.

## Acceptance Criteria

1. **Given** a user is using Ask Ernest on iPhone or Mac
   **When** they choose the global compose action
   **Then** the product opens a native compose surface
   **And** the user can begin drafting a new email from within Ask Ernest.
2. **Given** a user is viewing an email detail surface
   **When** they choose to reply
   **Then** the product opens a native reply surface tied to the selected message
   **And** the reply context is preserved appropriately.
3. **Given** a compose or reply surface is open
   **When** the user views the editor
   **Then** the interface presents the expected core fields and message-editing area clearly
   **And** the experience feels calm, readable, and native to the current platform.
4. **Given** the user opens compose or reply from triage-related flows
   **When** they enter the editor
   **Then** the product preserves enough surrounding context for the action to feel connected to the current workflow
   **And** the user is not disoriented about where they came from.
5. **Given** the product is used on iPhone and Mac
   **When** compose and reply are presented
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to touch-first or keyboard/mouse-first usage.
6. **Given** accessibility is required
   **When** compose and reply surfaces are implemented
   **Then** readable hierarchy, VoiceOver support, focus order, large touch targets where relevant, and keyboard accessibility on Mac are preserved.
7. **Given** compose or reply cannot initialize successfully
   **When** the failure is shown
   **Then** the product presents explicit, recoverable, user-safe feedback
   **And** it does not expose raw technical details.

## Tasks / Subtasks

- [ ] Build compose entry from global app navigation (AC: 1, 4, 5, 6, 7)
  - [ ] Add or connect the global compose entry point from the primary app navigation.
  - [ ] Present a native compose surface appropriate to each platform.
  - [ ] Preserve enough app context that the user can return without losing orientation.
- [ ] Build reply entry from email detail (AC: 2, 4, 5, 6, 7)
  - [ ] Add reply initiation from the email detail surface.
  - [ ] Pass selected-message context into the reply editor.
  - [ ] Preserve return-path continuity to email detail/triage context.
- [ ] Build base compose/reply editor UI shell (AC: 3, 5, 6)
  - [ ] Present core fields and message editing area clearly.
  - [ ] Ensure calm, readable, Apple-native hierarchy.
  - [ ] Keep editor scope limited to shell and core drafting behavior for this story.
- [ ] Implement recoverable initialization failure states (AC: 7)
  - [ ] Translate initialization issues into user-safe feedback.
  - [ ] Preserve retryability or clear next steps where possible.
- [ ] Add tests for compose/reply entry behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for route/context initialization and reply-context preservation.
  - [ ] UI tests for compose entry and reply entry on iPhone and Mac.
  - [ ] Accessibility checks for focus order, labels, and keyboard support where relevant.

## Dev Notes

### Story Intent

This story should establish the first safe compose/reply surfaces inside Ask Ernest. It is about opening the editor in the right places with the right context, not about sending mail yet. Keep it focused on entry points, editor shell, context preservation, and trust-safe failure behavior.

### Relationship to Earlier Planning

Epic 2 established the triage, category, and email-detail flows. Epic 3 should now let users act on that triage work by entering compose/reply without leaving the product. This story is the first slice of that action workflow.

### Relevant Requirements

- Epic 3 covers FR7, FR8, FR9, FR22, FR44, and FR45. This story primarily advances FR7 by enabling compose and reply entry from within Ask Ernest. [Source: _bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely]
- PRD requires that users can compose and reply to email from within Ask Ernest. [Source: _bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management]
- UX navigation requires Compose to remain globally reachable, and the email detail view to provide a primary reply action. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns] [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- The UX flow model defines email detail as the main action surface after triage. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Summary--Section--Email-Action]
- Architecture maps email reading and reply actions to `Features/EmailDetail`, compose to `Features/Compose`, and app navigation entry points to app/navigation structure. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]

### Architecture Compliance

- Put new-message composition logic and UI in `Features/Compose/`; keep reply entry integration in `Features/EmailDetail/` only as needed for initiation and context handoff. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Maintain feature-owned state and unidirectional data flow. If reply-context handoff crosses features, keep the interface explicit and minimal. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Consume unified internal mail/account models only. Do not leak provider-specific draft or thread payload structures into UI layers. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Keep user-facing errors friendly and technical details separate in logs. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Follow naming conventions: PascalCase for files/types and camelCase for properties/fields. [Source: _bmad-output/planning-artifacts/architecture.md#Naming-Patterns]

### UX Guardrails

- Compose and reply should feel like direct action within the calm triage workflow, not a context-breaking detour. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- Keep the editor calm, readable, and Apple-native, with strong hierarchy and legibility. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Typography-System] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Spacing--Layout-Foundation]
- On iPhone, Compose is a global tab-level action and email opening naturally leads to detail-view actions. On Mac, compose/reply should respect desktop expectations. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns]
- Preserve accessibility through readable hierarchy, VoiceOver support, focus clarity, and keyboard-first support where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Compose/reply state should integrate with local-first domain models and not depend on direct provider UI conventions. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Send boundaries are intentionally deferred to Story 3.2; do not partially implement send semantics here. [Source: _bmad-output/implementation-artifacts/3-1-compose-and-reply-entry-surfaces.md#Story-Intent]
- Trust-sensitive actions require explicit, understandable behavior and failure handling. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints] [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/Compose/ComposeView.swift`
- `Features/Compose/ComposeViewModel.swift` or equivalent editor-state type
- `Features/EmailDetail/` reply-action integration updates
- app navigation updates under `Apps/AskErnestApp/App/Navigation/` as needed
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for compose route initialization and reply-context initialization. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for global compose entry and reply entry on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for focus order, labels, target sizes, and keyboard support where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not implement send confirmation or send execution here.
- Do not implement attachment flows here.
- Do not implement AI draft generation here.
- Do not bypass feature boundaries by putting all compose logic into email detail.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-3-Reply-Compose-and-Complete-Email-Work-Safely`
- `_bmad-output/planning-artifacts/prd.md#Email-Account--Inbox-Management`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Summary--Section--Email-Action`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Typography-System`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Spacing--Layout-Foundation`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/2-6-triage-polish-offline-and-edge-states.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Epic 2 story set used as prior-flow continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 3.1 as the first Epic 3 slice for compose/reply entry and editor-shell behavior.
- Deliberately kept send, attachments, and AI draft generation out of scope for clean sequencing.
- Preserved triage-context continuity and feature-boundary discipline.

### File List

- `_bmad-output/implementation-artifacts/3-1-compose-and-reply-entry-surfaces.md`
