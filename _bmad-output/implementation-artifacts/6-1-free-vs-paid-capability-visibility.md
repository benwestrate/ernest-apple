# Story 6.1: Show free vs paid capability boundaries clearly

Status: ready-for-dev

## Story

As a user,
I want to understand which capabilities are included for free and which require an upgrade,
so that I can make informed decisions about how to use and expand Ernest.

## Acceptance Criteria

1. **Given** a user encounters a capability, workflow, or configuration option with plan-based availability
   **When** the product presents that option
   **Then** the product clearly indicates whether it is available in the free tier or requires paid access
   **And** the distinction is understandable without technical expertise.
2. **Given** a user reviews their current plan-related availability
   **When** the relevant surfaces are shown
   **Then** the product helps them understand what is currently included, what is limited, and what would be unlocked by upgrading
   **And** the presentation remains calm and trust-preserving.
3. **Given** a capability is limited on the free tier
   **When** the user encounters that limit
   **Then** the product explains the limitation explicitly
   **And** it does not imply that the capability is broken or randomly unavailable.
4. **Given** the product is used on iPhone and Mac
   **When** plan-based capability visibility is shown
   **Then** both platforms preserve the same business and trust model
   **And** each uses native interaction patterns appropriate to the device.
5. **Given** accessibility is required
   **When** free/paid capability messaging and related surfaces are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
6. **Given** plan-based capability visibility affects user expectations and upgrade decisions
   **When** the product renders free vs paid states
   **Then** the messaging remains grounded in approved entitlement and trust boundaries
   **And** the implementation does not overpromise capability that the current plan does not actually include.

## Tasks / Subtasks

- [ ] Build plan-visibility messaging patterns across relevant surfaces (AC: 1, 2, 3, 4, 5, 6)
  - [ ] Identify where free-vs-paid capability visibility must appear.
  - [ ] Present capability availability in clear, user-safe language.
  - [ ] Preserve calm, native presentation on iPhone and Mac.
- [ ] Surface current-plan and upgrade-value context (AC: 2, 3, 6)
  - [ ] Show what is included now versus what upgrading would unlock.
  - [ ] Make limitations explicit without implying failure or broken behavior.
- [ ] Connect capability visibility to approved entitlement boundaries (AC: 1, 3, 6)
  - [ ] Ensure the UI reflects actual entitlement state.
  - [ ] Prevent plan messaging from overstating availability.
- [ ] Add tests for plan-visibility behavior (AC: 1, 2, 3, 4, 5, 6)
  - [ ] Feature tests for correct free/paid labeling and limitation messaging.
  - [ ] UI tests for representative plan-state visibility on iPhone and Mac.
  - [ ] Accessibility checks for labels, hierarchy, and focus behavior.

## Dev Notes

### Story Intent

This story should make the business model legible before the product asks users to upgrade. Users should be able to tell what is available today, what is limited by their plan, and what additional value exists beyond the free tier—without the product feeling pushy, broken, or deceptive.

### Relationship to Earlier Work

- Epic 1 introduced free-tier single-account enforcement at onboarding.
- Epic 6 now broadens the commercial model beyond onboarding into visible plan-based capability understanding.
- Later Epic 6 stories can enforce specific limits and build the actual upgrade flow on top of this visibility foundation.

### Relevant Requirements

- FR59: users can use a free tier of Ask Ernest with limited AI and agent capabilities. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR60: users can access paid capabilities for more advanced triage, more agents, more tools, or stronger AI options. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR61: users can use a limited number of agents and tools on the free tier. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR62: users can upgrade when they want more complex workflow assistance. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- PRD business success and measurable outcomes emphasize upgrade demand for more agents, stronger AI, and richer workflows. [Source: _bmad-output/planning-artifacts/prd.md#Business-Success] [Source: _bmad-output/planning-artifacts/prd.md#Measurable-Outcomes]
- Architecture notes that subscription and entitlement enforcement can be deferred to v2, but the architecture should preserve the expansion path. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements] [Source: _bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment]

### Architecture Compliance

- Put user-facing entitlement visibility in the most relevant product surfaces (likely `Features/Settings/`, `Features/Agents/`, and other affected features) while avoiding scattered or contradictory plan logic. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Keep actual entitlement state as a distinct source of truth and do not encode plan assumptions purely in view logic. [Source: _bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis]
- Preserve feature-owned state and user-safe messaging. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Since backend entitlement enforcement is deferred, ensure the UI remains honest about the current product rules without implying nonexistent backend guarantees. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements]

### UX Guardrails

- Users should feel informed, not manipulated. Plan visibility should be clear and calm. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals]
- Advanced capabilities should be introduced intentionally and progressively. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns]
- Messaging about limits should explain the boundary, not mimic error states. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The UI should remain Apple-native and trust-preserving rather than sales-heavy. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve understandable labels, hierarchy, and keyboard/focus clarity where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Plan visibility must remain consistent with actual free-tier rules already established elsewhere, especially the free-tier account limit. [Source: _bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md]
- Limit messaging must not break manual/local workflows that are genuinely available. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- relevant UI updates in `Features/Settings/`, `Features/Agents/`, and other plan-sensitive feature surfaces
- optional shared capability-badge or plan-visibility primitives in `Core/SharedUI/` if genuinely cross-feature
- entitlement-state support in the relevant domain/service layer
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for correct free/paid visibility and honest limitation messaging. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for representative capability visibility states on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for labels, hierarchy, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the UI never claims paid availability when the current entitlement state does not support it. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not implement the full upgrade purchase flow here.
- Do not implement backend subscription enforcement here.
- Do not turn capability visibility into a dense pricing matrix UI.
- Do not present plan limitations as generic failures.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits`
- `_bmad-output/planning-artifacts/prd.md#Business-Success`
- `_bmad-output/planning-artifacts/prd.md#Measurable-Outcomes`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Additional-Requirements`
- `_bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Transferable-UX-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Epic 1 free-tier account limit story used as continuity context.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 6.1 for free-vs-paid capability visibility.
- Focused it on honest entitlement communication before enforcement and upgrade flow details.
- Kept pricing/purchase and backend subscription enforcement out of scope for later stories.

### File List

- `_bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md`
