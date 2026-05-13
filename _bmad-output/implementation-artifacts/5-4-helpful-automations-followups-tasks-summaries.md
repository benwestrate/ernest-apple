# Story 5.4: Surface follow-up suggestions, extracted tasks, and helpful summaries

Status: ready-for-dev

## Story

As a user,
I want Ernest to surface helpful follow-up suggestions, extracted tasks, and summaries from my email,
so that I can act faster without manually extracting everything myself.

## Acceptance Criteria

1. **Given** a user is viewing relevant email or triage content
   **When** helpful automation outputs are available
   **Then** the product can surface follow-up suggestions, extracted tasks, or summaries in understandable ways
   **And** the user can distinguish these outputs from direct user-authored actions.
2. **Given** helpful automation outputs are shown
   **When** the user reviews them
   **Then** the outputs are presented in calm, understandable, trust-preserving language
   **And** the user is not forced to accept or act on them automatically.
3. **Given** the user’s AI processing mode or permission configuration limits automation behavior
   **When** follow-up, task, or summary generation is requested or triggered
   **Then** the product respects those configured local/remote boundaries
   **And** remote processing is never used outside the allowed mode.
4. **Given** helpful automation output is unavailable, partial, or fails
   **When** the user views the relevant surface
   **Then** the product provides explicit, recoverable, user-safe feedback
   **And** the user remains able to continue manually.
5. **Given** the product is used on iPhone and Mac
   **When** helpful automation outputs are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** automation outputs and related states are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** follow-up suggestions, extracted tasks, and summaries are trust-sensitive AI outputs
   **When** they are generated or shown
   **Then** the resulting state remains grounded in approved runtime and trust/audit boundaries
   **And** the implementation preserves user control, transparency, and non-automatic behavior.

## Tasks / Subtasks

- [ ] Build UI surfaces for follow-up suggestions, task extraction, and summaries (AC: 1, 2, 5, 6)
  - [ ] Present outputs in relevant email and/or triage contexts.
  - [ ] Ensure the outputs are distinguishable from user-authored or executed actions.
  - [ ] Keep the presentation calm, scannable, and native on iPhone and Mac.
- [ ] Integrate helpful automation generation with AI mode boundaries (AC: 3, 4, 7)
  - [ ] Respect Local Only / Ask Every Time / Remote Allowed behavior.
  - [ ] Prevent disallowed remote execution.
  - [ ] Preserve manual workflow continuity if generation is unavailable or declined.
- [ ] Implement explicit non-automatic interaction model (AC: 2, 7)
  - [ ] Ensure suggestions, tasks, and summaries are advisory outputs unless a later explicit user action applies them.
  - [ ] Avoid any implication that suggestions have already acted on the user’s behalf.
- [ ] Connect helpful automation outputs to approved runtime and trust/audit boundaries (AC: 7)
  - [ ] Use approved AI runtime integration for generation.
  - [ ] Record meaningful generation/showing events through approved trust mechanisms where appropriate.
- [ ] Add tests for helpful automation behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for output rendering, AI mode enforcement, non-automatic semantics, and failure/manual fallback behavior.
  - [ ] UI tests for display/use on iPhone and Mac.
  - [ ] Accessibility checks for content clarity and focus behavior.

## Dev Notes

### Story Intent

This story should introduce useful automation outputs without crossing into autonomous action. Ernest may suggest, summarize, or extract, but the user must remain in control. The outputs should feel genuinely helpful and time-saving while remaining clearly advisory.

### Relationship to Earlier Work

- Story 5.1 established AI mode controls.
- Stories 5.2 and 5.3 established bounded agent configuration.
- Story 5.4 should provide the first broad set of useful bounded automation outputs users actually see in everyday workflow.

### Relevant Requirements

- FR19: users can receive AI-assisted follow-up suggestions. [Source: _bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage]
- FR20: users can receive AI-extracted tasks from email. [Source: _bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage]
- FR39: users can configure agents to prepare summaries. [Source: _bmad-output/planning-artifacts/prd.md#Agent-Workflows]
- PRD success criteria emphasize fast clarity, reduced burden, and assistant-like usefulness. [Source: _bmad-output/planning-artifacts/prd.md#Executive-Summary] [Source: _bmad-output/planning-artifacts/prd.md#User-Success]
- Architecture places categorization, summaries, drafting assistance, task extraction, and follow-up interpretation inside `Core/AIAgentRuntime/`. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### Architecture Compliance

- Keep presentation in relevant feature surfaces (`Features/TriageDashboard/`, `Features/CategoryDetail/`, `Features/EmailDetail/`) while keeping generation logic behind `Core/AIAgentRuntime/`. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Respect AI mode enforcement through approved runtime boundaries rather than ad hoc UI logic. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve provider-agnostic and model-agnostic output semantics where possible. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Record meaningful AI-output generation/showing events through local-first trust/audit capture where appropriate. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Maintain feature-owned state and user-safe feedback. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns] [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- AI should feel useful and user-centric, not opaque or bossy. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision]
- The user should feel helped, not managed; automation should reduce anxiety, not create it. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- Outputs must be clearly distinguishable from actions already taken. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications]
- Feedback for unavailable or failed automation should be explicit, calm, and recoverable. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- Accessibility must preserve readable hierarchy, understandable labels, and keyboard/focus clarity where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Local-first assistance remains preferred, with remote execution gated by the configured AI mode and approved proxy boundaries. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions]
- Automation outputs must not silently perform trust-sensitive actions. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Failures or unavailability must preserve manual workflow continuity. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- relevant UI updates in `Features/TriageDashboard/`, `Features/CategoryDetail/`, and/or `Features/EmailDetail/`
- `Core/AIAgentRuntime/` integration for follow-up/task/summary generation
- optional shared UI primitives for suggestion/task/summary cards in `Core/SharedUI/` if genuinely cross-feature
- `Core/AuditTrust/` integration for meaningful AI-output generation/showing events
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for AI mode enforcement, output rendering, non-automatic semantics, and failure/manual fallback behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for helpful automation outputs on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for content clarity, labels, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring helpful outputs are not represented as completed actions. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Scope Boundaries / Anti-Drift

- Do not automatically create reminders, calendar events, or outbound sends here.
- Do not blur the line between suggestion and execution.
- Do not expand into full integration-setup workflows here.
- Do not overcomplicate the UI with dense automation dashboards.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage`
- `_bmad-output/planning-artifacts/prd.md#Agent-Workflows`
- `_bmad-output/planning-artifacts/prd.md#Executive-Summary`
- `_bmad-output/planning-artifacts/prd.md#User-Success`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Project-Vision`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Design-Implications`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md`
- `_bmad-output/implementation-artifacts/5-2-customize-predefined-agents-and-bounded-actions.md`
- `_bmad-output/implementation-artifacts/5-3-create-custom-agents.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Stories 5.1–5.3 used as Epic 5 continuity sources.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 5.4 for helpful automation outputs: follow-up suggestions, extracted tasks, and summaries.
- Preserved advisory/non-automatic semantics and AI-mode enforcement.
- Kept reminder/event creation and other acted-on integrations out of scope for later stories.

### File List

- `_bmad-output/implementation-artifacts/5-4-helpful-automations-followups-tasks-summaries.md`
