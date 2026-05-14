# Story 6.2: Enforce free-tier limits on agents, tools, and advanced AI capability

Status: ready-for-dev

## Story

As a free-tier user,
I want Ernest to enforce my plan’s limits clearly and predictably,
so that I understand what is available now and what requires an upgrade.

## Acceptance Criteria

1. **Given** a user is on the free tier
   **When** they attempt to use more agents, more tools, or stronger AI capability than their plan allows
   **Then** the product prevents the disallowed usage
   **And** it explains the limit clearly rather than behaving as if the feature is broken.
2. **Given** the product enforces a free-tier limit
   **When** the limitation is shown
   **Then** the user can understand what limit was reached and what category of capability would be unlocked by upgrading
   **And** the messaging remains calm and trust-preserving.
3. **Given** a user is still within their free-tier limits
   **When** they use supported free-tier agent, tool, or AI capabilities
   **Then** the product allows normal use without unnecessary upgrade interruption.
4. **Given** a capability is blocked because of plan limits rather than technical failure or permissions
   **When** the user encounters the restriction
   **Then** the product distinguishes the plan-limit state from unavailable, denied, or broken states
   **And** it does not misrepresent the cause.
5. **Given** the product is used on iPhone and Mac
   **When** free-tier enforcement and related messaging are shown
   **Then** both platforms preserve the same entitlement model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** plan-limit messaging, blocked states, and related controls are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** free-tier enforcement affects trust-sensitive product behavior
   **When** limits are checked and applied
   **Then** the resulting state remains grounded in approved entitlement logic and trust boundaries
   **And** the implementation preserves honest limitation semantics.

## Tasks / Subtasks

- [ ] Implement free-tier entitlement checks for agents, tools, and advanced AI capability (AC: 1, 3, 7)
  - [ ] Define or connect the source of truth for free-tier limits.
  - [ ] Block disallowed usage at the correct boundaries.
  - [ ] Preserve normal flow when the user is within limits.
- [ ] Build clear plan-limit messaging and blocked states (AC: 1, 2, 4, 5, 6)
  - [ ] Explain reached limits in user-safe language.
  - [ ] Distinguish plan-limit blocks from technical, permission, or availability failures.
  - [ ] Preserve calm, native presentation on iPhone and Mac.
- [ ] Integrate free-tier enforcement into relevant feature surfaces (AC: 1, 3, 4, 5, 7)
  - [ ] Apply limit checks in agent, tool, and advanced-AI related flows.
  - [ ] Avoid scattered or contradictory entitlement behavior across features.
- [ ] Add tests for free-tier enforcement behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for allowed vs blocked behavior and honest cause labeling.
  - [ ] UI tests for representative blocked states on iPhone and Mac.
  - [ ] Accessibility checks for messaging clarity, labels, and focus behavior.

## Dev Notes

### Story Intent

This story should make plan enforcement feel predictable and fair. The user should never have to guess whether Ernest is failing, misconfigured, or simply limited by their plan. Limits should be enforced clearly, but without interrupting legitimate free-tier usage or making the product feel hostile.

### Relationship to Earlier Work

- Story 6.1 established clear free-vs-paid capability visibility.
- Story 6.2 should operationalize that visibility by enforcing actual free-tier limits on agents, tools, and advanced AI paths.
- Later Epic 6 stories can extend enforcement into multiple-account access and upgrade flow.

### Relevant Requirements

- FR59: users can use a free tier of Ask Ernest with limited AI and agent capabilities. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR60: users can access paid capabilities for more advanced triage, more agents, more tools, or stronger AI options. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR61: users can use a limited number of agents and tools on the free tier. [Source: _bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits]
- FR27 remains relevant because stronger remote AI capability is positioned as optional premium functionality. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- Architecture notes that entitlement enforcement can be deferred to v2 operationally, but the architecture should preserve the path; this story should establish coherent in-product enforcement semantics without assuming a full backend billing system exists yet. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements] [Source: _bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment]

### Architecture Compliance

- Keep entitlement checks behind a coherent source of truth rather than scattering plan logic directly in multiple UI views. [Source: _bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis]
- Integrate blocked-state rendering in the relevant feature surfaces (`Features/Agents/`, settings, AI-related surfaces, etc.) while preserving shared entitlement semantics. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Maintain feature-owned state and user-safe error/limit messaging. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Since full backend entitlement enforcement is deferred, keep the UX honest about current product-state rules without implying stronger billing guarantees than exist. [Source: _bmad-output/planning-artifacts/architecture.md#Additional-Requirements]

### UX Guardrails

- Limits should explain a plan boundary, not imitate a broken feature. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Users should feel informed, not tricked or manipulated. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals]
- Upgrade framing should remain calm and intentional, not overly sales-heavy. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve understandable blocked-state labels, hierarchy, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Enforcement should remain consistent with previously established free-tier account-limit behavior. [Source: _bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md]
- Plan-limit blocking must not disrupt features that are genuinely included in the free tier. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]
- Advanced-AI gating must remain compatible with remote-AI trust boundaries and mode controls already defined in Epic 5. [Source: _bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md]
- Capability states, required limit checks, blocked-state rendering rules, and the distinction between local product limits and backend billing enforcement must follow the trust/AI/entitlement contract artifact. [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]

### Suggested File Targets

- entitlement-check integration in relevant feature surfaces such as `Features/Agents/` and AI-related settings or runtime entry points
- optional shared plan-limit messaging primitives in `Core/SharedUI/` if genuinely cross-feature
- entitlement-state support in the relevant domain/service layer
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for free-tier allowed vs blocked behavior, correct cause labeling, and non-interruption of valid free-tier use. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for representative blocked states on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for blocked-state labels, hierarchy, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring the UI never mislabels a plan block as a technical failure or vice versa. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Scope Boundaries / Anti-Drift

- Do not implement full billing or purchase flow here.
- Do not implement multiple-account upgrade unlocking here.
- Do not present plan-limit blocks as generic errors.
- Do not weaken valid free-tier functionality with overbroad gating.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Access-Monetization--Limits`
- `_bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Additional-Requirements`
- `_bmad-output/planning-artifacts/architecture.md#Infrastructure--Deployment`
- `_bmad-output/planning-artifacts/architecture.md#Decision-Impact-Analysis`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Primary-Emotional-Goals`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md`
- `_bmad-output/implementation-artifacts/1-6-enforce-free-tier-account-limits-during-account-setup.md`
- `_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md`
- `_bmad-output/implementation-artifacts/6-1-free-vs-paid-capability-visibility.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 6.1 used as entitlement-visibility continuity source.
- Epic 1 and Epic 5 stories used as enforcement-boundary context.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 6.2 for free-tier enforcement of agents, tools, and advanced AI capability limits.
- Focused it on honest entitlement enforcement and clear distinction from technical failures.
- Kept billing flow and multiple-account unlocking out of scope for later stories.
- Updated Story 6.2 through approved Correct Course proposal to reference the trust/AI/entitlement contract artifact.

### File List

- `_bmad-output/implementation-artifacts/6-2-enforce-free-tier-capability-limits.md`
