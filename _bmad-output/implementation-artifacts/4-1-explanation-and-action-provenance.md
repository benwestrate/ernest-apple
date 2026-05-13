# Story 4.1: Show why an email is here and what action path led to it

Status: ready-for-dev

## Story

As a user,
I want to understand why an email is in a given category and what action path led to that state,
so that I can trust Ernest’s behavior and judge whether it needs correction.

## Acceptance Criteria

1. **Given** a user is viewing an email in category detail or email detail
   **When** they access the trust explanation surface
   **Then** the product shows a clear explanation of why the email is currently in that category
   **And** the explanation is understandable without requiring technical knowledge.
2. **Given** an email’s current state depends on prior triage or system actions
   **When** the explanation is shown
   **Then** the user can understand what action path or reasoning led to the current state
   **And** the product preserves a calm, trust-preserving presentation.
3. **Given** explanation data is unavailable, partial, or cannot be resolved fully
   **When** the user opens the explanation surface
   **Then** the product communicates the limitation explicitly
   **And** it does not invent false certainty or hide the gap.
4. **Given** the product is used on iPhone and Mac
   **When** explanation and provenance surfaces are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
5. **Given** accessibility is required
   **When** explanation and provenance content are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
6. **Given** explanation/provenance reflects trust-sensitive AI or user-directed actions
   **When** the surface is rendered
   **Then** the information shown is backed by approved audit/trust data
   **And** the implementation does not rely on ad hoc or untraceable UI-only reasoning.

## Tasks / Subtasks

- [ ] Build explanation surface entry from category detail and email detail (AC: 1, 4, 5)
  - [ ] Provide a clear “Why this is here” or equivalent trust explanation affordance.
  - [ ] Support platform-appropriate presentation on iPhone and Mac.
  - [ ] Preserve surrounding triage context and orientation.
- [ ] Implement explanation/provenance presentation (AC: 1, 2, 4, 5)
  - [ ] Show category reasoning in understandable, user-safe language.
  - [ ] Show relevant action-path/provenance information without exposing raw internals.
  - [ ] Keep the presentation calm, legible, and trust-preserving.
- [ ] Handle unavailable or partial explanation states (AC: 3)
  - [ ] Explicitly communicate when explanation confidence or availability is limited.
  - [ ] Avoid fabricated certainty or misleading fallback text.
- [ ] Connect explanation surface to approved trust/audit sources (AC: 6)
  - [ ] Use structured trust/audit data as the basis for explanation display.
  - [ ] Preserve clear boundaries between source-of-truth event data and user-facing summarization.
- [ ] Add tests for explanation/provenance behavior (AC: 1, 2, 3, 4, 5, 6)
  - [ ] Feature tests for explanation rendering, partial-data handling, and source-backed provenance display.
  - [ ] UI tests for opening explanation on iPhone and Mac.
  - [ ] Accessibility checks for content hierarchy and interaction clarity.

## Dev Notes

### Story Intent

This story is the first trust surface in Epic 4. It should make Ernest’s categorization and action path legible enough that users can judge whether the system behaved correctly. The explanation must not feel like marketing language or opaque AI theater; it should feel grounded, modest, and traceable.

### Relationship to Earlier Work

- Epic 2 introduced a “Why this is here” trust surface inside email detail.
- Epic 4.1 should formalize and deepen that concept into a structured explanation/provenance capability rather than leaving it as a lightweight placeholder.
- Later Epic 4 stories can build on this for correction learning, audit review, and recovery flows.

### Relevant Requirements

- FR47 requires that users can see what action was taken, when it occurred, and what agent, model, or rule was responsible. This story begins satisfying that need at the explanation/provenance surface level. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency]
- FR48 requires that users can understand and recover from AI mistakes without losing trust in the product. Explanation is a prerequisite to that recovery. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency]
- PRD risk mitigations emphasize that AI actions must be transparent and reviewable, and that correction depends on understandable mistakes. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]
- UX requires a visible “Why this is here” trust explanation surface in email detail and explanation affordances in category detail. [Source: _bmad-output/planning-artifacts/epics.md#UX-Design-Requirements]
- Architecture assigns audit/event trust reasoning to `Core/AuditTrust` and positions explainability surfaces as a cross-cutting concern. [Source: _bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### Architecture Compliance

- Keep explanation UI in the relevant feature surfaces (`Features/CategoryDetail/`, `Features/EmailDetail/`) but derive provenance/trust data from approved trust/audit boundaries, not ad hoc UI state. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Use structured trust/audit records as the source of truth for action-path information. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Maintain provider-agnostic and model-agnostic feature behavior; explanation should not leak raw provider or model internals. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Keep user-facing explanations friendly and technical details separated into logs/trust data layers. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Maintain feature-owned state and unidirectional data flow for explanation loading/presentation. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]

### UX Guardrails

- Explanation should build confidence and trust, not overwhelm users with AI internals. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- Trust must be earned through interaction, not claimed. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Error or partial-data feedback must be explicit and helpful, not hidden. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The surface should remain calm, readable, and accessible on both iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Trust-sensitive events must remain locally auditable and should be surfaced from local-first append-only records. [Source: _bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- The system should avoid false certainty in explanation when data is incomplete or unavailable. This is implied by the overall trust posture and reliability requirements. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/EmailDetail/WhyThisIsHereView.swift` or equivalent explanation surface
- `Features/CategoryDetail/` explanation affordance updates
- `Core/AuditTrust/` explanation/provenance query integration
- optional shared trust explanation presentation primitive in `Core/SharedUI/` if genuinely cross-feature
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for explanation rendering from trust/audit data, partial-data disclosure, and user-safe wording behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for opening explanation/provenance on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for content hierarchy, labels, and keyboard/focus behavior where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not build the full audit log timeline UI here.
- Do not turn explanation into raw debug or developer diagnostics.
- Do not fabricate model confidence or reasoning if the system cannot support it.
- Do not add deep learning-preference editing here.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Cross-Cutting-Concerns-Identified`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns`
- `_bmad-output/planning-artifacts/epics.md#UX-Design-Requirements`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/2-3-email-detail-reading-surface.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Epic 2 and Epic 3 trust surfaces used as prior continuity context.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 4.1 as the first Epic 4 trust-explanation and provenance story.
- Positioned it as the structured evolution of the earlier lightweight “Why this is here” surface.
- Kept full audit timeline and deeper correction-learning mechanics out of scope for later stories.

### File List

- `_bmad-output/implementation-artifacts/4-1-explanation-and-action-provenance.md`
