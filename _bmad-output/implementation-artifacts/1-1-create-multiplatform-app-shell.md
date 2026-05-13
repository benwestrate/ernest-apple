# Story 1.1: Create the multiplatform app shell

Status: ready-for-dev

## Story

As a user,
I want Ask Ernest to launch on iPhone and Mac,
so that I can access the product on both supported platforms.

## Acceptance Criteria

1. **Given** a supported iPhone or Mac with Ask Ernest installed
   **When** the user launches the app
   **Then** the app opens successfully without crashing
   **And** the user is shown the initial Ask Ernest app shell.
2. **Given** the app is available on both supported platforms
   **When** the app launches on iPhone and Mac
   **Then** the experience uses a shared product identity and consistent top-level information architecture
   **And** each platform uses native presentation appropriate to iPhone or Mac.
3. **Given** the app shell is the first deliverable in Epic 1
   **When** the initial app shell is implemented
   **Then** it provides the navigation entry point needed for onboarding and triage flows in later stories
   **And** it does not require future Epic 1 stories to function as a launchable app shell.
4. **Given** accessibility is required from the start
   **When** the initial app shell is presented
   **Then** standard Apple accessibility primitives are available to the shell structure
   **And** the shell supports future VoiceOver, keyboard, dynamic type, and reduced-motion enhancements.

## Tasks / Subtasks

- [ ] Initialize the native multiplatform app shell (AC: 1, 2, 3)
  - [ ] Create the SwiftUI app entry point for the supported Apple targets.
  - [ ] Establish a minimal launchable root scene for iPhone and Mac.
  - [ ] Keep platform-specific presentation hooks explicit rather than hiding them behind web-style abstractions.
- [ ] Add top-level navigation scaffolding (AC: 2, 3, 4)
  - [ ] Provide the navigation entry point needed for onboarding.
  - [ ] Preserve space for later triage dashboard and Mac workspace routing.
  - [ ] Keep shared product identity consistent across both platforms.
- [ ] Add baseline accessibility and launch verification (AC: 1, 4)
  - [ ] Ensure root views expose standard SwiftUI accessibility behavior.
  - [ ] Verify dynamic type and reduced-motion compatibility are not blocked by shell choices.
  - [ ] Add smoke coverage for successful launch on iPhone and Mac targets.

## Dev Notes

### Story Intent

This story creates the smallest useful native app shell for Ask Ernest. It should make the product launchable on iPhone and Mac and provide the foundation for onboarding and triage routing without pulling in account connection, inbox sync, or feature-specific UI.

### Relevant Requirements

- Epic 1 covers FR2, FR3, FR4, FR5, FR10, FR15, FR17, FR29, FR54, FR55, FR56, FR57, FR58, and FR63. This story primarily advances FR55 and FR56. [Source: _bmad-output/planning-artifacts/epics.md#Epic-1-Connect-Accounts-and-Reach-a-First-Useful-Inbox]
- The PRD defines Ask Ernest as a native Apple-platform product for iPhone and Mac. [Source: _bmad-output/planning-artifacts/prd.md#Platform-Requirements]
- Architecture selects a clean native SwiftUI app foundation with SwiftData enabled as the starting point. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]

### Architecture Compliance

- Use Swift and SwiftUI as the primary app foundation. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Keep app shell and navigation structure separate from feature implementation. [Source: _bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure]
- Preserve distinct native iPhone and Mac layouts with shared information architecture. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]

### UX Guardrails

- The shell should feel calm, native, and Apple-first from the first launch. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles]
- iPhone should remain touch-first and Mac keyboard/mouse-first while preserving a coherent shared mental model. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Platform-Strategy]
- Accessibility should be treated as part of initial product quality, not a later enhancement. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Suggested File Targets

- `Apps/AskErnestApp/App/AskErnestApp.swift`
- `Apps/AskErnestApp/App/Navigation/`
- `Apps/AskErnestApp/App/RootView.swift`
- launch smoke tests under the repo's app test target

### Testing Requirements

- Add smoke tests or target-level verification that the app launches on iPhone and Mac.
- Verify the root shell can present platform-appropriate navigation without crashing.
- Include baseline accessibility checks for the root shell.

### Scope Boundaries / Anti-Drift

- Do not implement account connection, onboarding steps, mail sync, triage UI, or agent setup in this story.
- Do not introduce cross-platform web abstractions.
- Do not overbuild navigation beyond what later Epic 1 stories need.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-1-Connect-Accounts-and-Reach-a-First-Useful-Inbox`
- `_bmad-output/planning-artifacts/prd.md#Platform-Requirements`
- `_bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation`
- `_bmad-output/planning-artifacts/architecture.md#Complete-Project-Directory-Structure`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Experience-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`

## Dev Agent Record

### Agent Model Used

GPT-5

### Debug Log References

- Split from inline Epic 1 content in `_bmad-output/planning-artifacts/epics.md`.

### Completion Notes List

- Created Story 1.1 as a ready-for-dev implementation artifact.
- Kept scope limited to launchable native app shell and top-level navigation foundation.

### File List

- `_bmad-output/implementation-artifacts/1-1-create-multiplatform-app-shell.md`
