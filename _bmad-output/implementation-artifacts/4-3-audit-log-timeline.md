# Story 4.3: Review a timeline of AI and user-directed actions

Status: ready-for-dev

## Story

As a user,
I want to review a timeline of important AI and user-directed actions,
so that I can see what happened, when it happened, and why I should trust the system’s behavior.

## Acceptance Criteria

1. **Given** a user opens the audit history surface
   **When** the timeline is displayed
   **Then** the product shows a chronological view of relevant AI and user-directed actions
   **And** each entry is understandable without requiring technical expertise.
2. **Given** an audit entry is shown
   **When** the user reviews it
   **Then** they can understand what action occurred, when it occurred, and what agent, model, rule, or user action was responsible where relevant
   **And** the information is presented in trust-preserving language.
3. **Given** the user wants to inspect more detail for a timeline item
   **When** they open the item
   **Then** the product provides deeper but still understandable detail
   **And** it remains grounded in approved audit/trust data.
4. **Given** audit entries are unavailable, partial, stale, or cannot be fully resolved
   **When** the audit timeline is shown
   **Then** the product communicates those limitations explicitly
   **And** it does not fabricate completeness or hide important gaps.
5. **Given** the product is used on iPhone and Mac
   **When** the audit history surface is used
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** the audit timeline and detail entries are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** audit history reflects trust-sensitive product behavior
   **When** the timeline is rendered
   **Then** it is sourced from approved local-first audit/trust records
   **And** the implementation preserves data integrity, user-safe language, and traceability.

## Tasks / Subtasks

- [ ] Build audit history entry and timeline surface (AC: 1, 5, 6)
  - [ ] Add an audit history surface entry point in the product’s trust/navigation model.
  - [ ] Present a chronological timeline suited to iPhone and Mac.
  - [ ] Keep the surface calm, readable, and trust-oriented.
- [ ] Implement audit timeline entries and item detail views (AC: 2, 3, 6)
  - [ ] Show action, timestamp, and responsible actor/rule/model/user context where relevant.
  - [ ] Provide deeper detail views without exposing raw technical internals unnecessarily.
  - [ ] Preserve understandable labels and hierarchy.
- [ ] Handle missing, partial, stale, or unresolved audit states (AC: 4)
  - [ ] Explicitly disclose when the timeline or an entry is incomplete.
  - [ ] Avoid false completeness or misleading certainty.
- [ ] Connect the timeline to approved audit/trust records (AC: 7)
  - [ ] Use local-first append-only audit records as the source of truth.
  - [ ] Preserve traceability from UI entries back to approved trust/audit data.
- [ ] Add tests for audit history behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for ordering, entry rendering, detail expansion, and incomplete-state disclosure.
  - [ ] UI tests for audit timeline usage on iPhone and Mac.
  - [ ] Accessibility checks for timeline readability and detail interaction.

## Dev Notes

### Story Intent

This story provides the dedicated audit-log review capability for Epic 4. Users should be able to look back at meaningful system and user-directed actions and understand them without having to infer trust from opaque behavior. The audit history should feel grounded, calm, and reviewable—not like developer logs and not like vague reassurance.

### Relationship to Earlier Work

- Story 4.1 introduced explanation and action provenance at the email/category level.
- Story 4.2 introduced structured correction-learning signal capture.
- Story 4.3 should expose a broader audit timeline view over those trust-sensitive events and related actions.

### Relevant Requirements

- FR46 requires that users can review an audit log of AI actions, changes, and user-directed operations. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency]
- FR47 requires that users can see what action was taken, when it occurred, and what agent, model, or rule was responsible. [Source: _bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency]
- PRD technical constraints require a complete and thorough audit log whenever AI manipulates or changes information or takes an action for the user. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Architecture defines audit/trust as a core boundary, with local-first append-only immutable records and explainability-supporting records. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- UX component strategy explicitly calls for an audit log item in the reusable component roadmap. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Implementation-Roadmap]

### Architecture Compliance

- Put audit history UI in `Features/AuditHistory/`, as specified by the architecture mapping. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Source the timeline exclusively from approved local-first audit/trust records; do not synthesize unsupported timeline entries from ad hoc feature state. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve append-only semantics and traceability in any timeline rendering or detail view. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Keep user-facing language friendly and understandable while keeping technical details in structured records/logs. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Maintain feature-owned state and unidirectional flow for timeline data loading and detail expansion. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]

### UX Guardrails

- Auditability should make AI actions transparent and reviewable without overwhelming the user. [Source: _bmad-output/planning-artifacts/prd.md#Risk-Mitigations]
- The UI should preserve calm, clarity, and trust rather than feel like a debugging console. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision]
- Feedback about missing or partial history must be explicit and honest. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Accessibility must include readable timeline hierarchy, VoiceOver clarity, and keyboard-friendly inspection on Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Audit records are local-first, append-only, and immutable; the UI should reflect those assumptions rather than enabling destructive editing patterns. [Source: _bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Audit event payload fields, immutability rules, user-visible summary constraints, and partial-history semantics must follow the trust/AI/entitlement contract artifact. [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]
- Audit history should remain useful offline wherever local records are available. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode]
- Missing or stale sync detail must not imply that no action ever occurred. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/AuditHistory/AuditHistoryView.swift`
- `Features/AuditHistory/AuditHistoryViewModel.swift` or equivalent feature-state type
- `Features/AuditHistory/AuditHistoryDetailView.swift` or equivalent detail surface
- `Core/AuditTrust/` query/integration support for timeline and detail retrieval
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for chronological ordering, responsible-actor rendering, partial-data disclosure, and detail inspection behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for audit history access and timeline review on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for timeline hierarchy, item labels, and keyboard/focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the UI never hides unresolved gaps by implying complete history when it does not have it. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not implement destructive editing of audit history.
- Do not reduce timeline entries to vague generic summaries that break traceability.
- Do not turn the audit history UI into a raw developer log viewer.
- Do not add deep filtering or analytics unless clearly needed for MVP scope.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Trust-Correction--Transparency`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Risk-Mitigations`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Implementation-Roadmap`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md`
- `_bmad-output/implementation-artifacts/4-2-correction-learning-signals.md`
- `_bmad-output/implementation-artifacts/4-1-explanation-and-action-provenance.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 4.1 used as explanation/provenance continuity source.
- Story 4.2 used as learning-signal continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 4.3 as the audit log timeline story for Epic 4.
- Grounded the UI in local-first append-only audit records and honest partial-data disclosure.
- Kept advanced filtering and analytics out of scope for MVP-oriented planning.
- Updated Story 4.3 through approved Correct Course proposal to reference the trust/AI/entitlement contract artifact.

### File List

- `_bmad-output/implementation-artifacts/4-3-audit-log-timeline.md`
