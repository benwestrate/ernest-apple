# Story 1.9: Show the triaged inbox on Mac with native multi-column layout

Status: ready-for-dev

## Story

As a Mac user,
I want the same triage model in a desktop layout,
so that I can work efficiently with keyboard and larger screen space.

## Acceptance Criteria

1. **Given** a user completes onboarding on Mac
   **When** their first inbox view is shown
   **Then** the app displays the triage experience in a native multi-column Mac layout
   **And** the layout follows the locked v1 Mac UX direction.
2. **Given** the Mac triage inbox is displayed
   **When** the user views the main workspace
   **Then** the interface includes a persistent sidebar, category list, email list, and detail pane structure as appropriate
   **And** the information hierarchy remains consistent with the iPhone triage model.
3. **Given** the canonical v1 categories are part of the triage model
   **When** the sidebar and content areas are rendered
   **Then** the user can understand what matters first from the Mac layout
   **And** the highest-priority category remains easy to identify and access.
4. **Given** the Mac experience is keyboard- and pointer-oriented
   **When** the user navigates the triage interface
   **Then** the layout supports native desktop interaction expectations
   **And** key navigation flows are compatible with keyboard-first use.
5. **Given** the inbox content is not yet available or is still being prepared
   **When** the Mac triage experience loads
   **Then** the app shows clear loading or empty states consistent with the calm trust-preserving UX direction
   **And** the user is not shown a broken or ambiguous first-use state.

## Tasks / Subtasks

- [ ] Route completed Mac onboarding to the triage workspace (AC: 1)
  - [ ] Make the Mac triage workspace the first post-onboarding destination on Mac.
  - [ ] Preserve shared information architecture with iPhone.
- [ ] Build native Mac multi-column triage layout (AC: 1, 2, 3, 4)
  - [ ] Include persistent sidebar/category navigation.
  - [ ] Support category list, email list, and detail pane structure as appropriate.
  - [ ] Keep highest-priority category easy to identify and access.
- [ ] Add keyboard and pointer-first navigation behavior (AC: 4)
  - [ ] Support expected focus movement and keyboard navigation for the main workspace.
  - [ ] Preserve global Search and Compose access where relevant.
- [ ] Implement Mac first-use empty/loading states (AC: 5)
  - [ ] Use calm, explicit loading/empty states.
  - [ ] Avoid broken split-view or ambiguous empty-pane behavior.
- [ ] Add tests for Mac first inbox behavior (AC: 1, 2, 3, 4, 5)
  - [ ] UI tests for post-onboarding routing and multi-column structure.
  - [ ] Keyboard navigation checks.
  - [ ] Accessibility checks for sidebar/list/detail semantics.

## Dev Notes

### Story Intent

This story creates the first useful Mac inbox after onboarding. It should provide the Mac-native workspace shell for triage without implementing every later category, detail, correction, or priority workflow.

### Relationship to Later Epic 2 Stories

Epic 2 deepens triage surfaces on both iPhone and Mac. This story owns Mac first-use arrival, multi-column workspace structure, and initial trust-preserving states.

### Relevant Requirements

- FR5, FR10, FR15, FR17, and FR56 are advanced by showing a first grouped triaged inbox on Mac. [Source: _bmad-output/planning-artifacts/epics.md#FR-Coverage-Map]
- UX requires Mac to use persistent sidebar and multi-column productivity workflows while keeping information architecture consistent with iPhone. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy]
- Architecture requires distinct native layouts for iPhone and Mac with shared information architecture. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]

### Architecture Compliance

- Put Mac triage workspace UI/state in feature-owned triage dashboard or app navigation boundaries as appropriate. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Consume unified internal mail/category models. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Keep provider-specific sync concerns out of Mac UI. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### UX Guardrails

- Mac should be keyboard/mouse-first with native desktop expectations. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Platform-Strategy]
- Use sidebar and multi-column structure to support scanning and productivity. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns]
- Preserve accessibility including keyboard navigation and VoiceOver-friendly structure. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Features/TriageDashboard/`
- `Apps/AskErnestApp/App/Navigation/`
- Mac-specific layout files or platform branches as established by the app architecture
- related Mac UI tests

### Testing Requirements

- Add UI coverage for completing onboarding on Mac and landing in the triage workspace.
- Add tests/checks for sidebar/category/list/detail structure.
- Add keyboard navigation and accessibility verification.

### Scope Boundaries / Anti-Drift

- Do not implement full category drill-in, email detail behavior, correction flows, or audit surfaces here.
- Do not make Mac a stretched iPhone layout.
- Do not require remote AI or live sync for first-use loading/empty state.

### References

- `_bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/implementation-artifacts/2-1-triage-dashboard-and-category-summary.md`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.9 as a ready-for-dev implementation artifact.
- Scoped this to first-use Mac triage workspace structure.

### File List

- `_bmad-output/implementation-artifacts/1-9-show-triaged-inbox-on-mac-with-native-multi-column-layout.md`
