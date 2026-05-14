# Story 2.5: Move through priority email first in a focused triage flow

Status: ready-for-dev

## Story

As a user,
I want Ask Ernest to guide me through the most important email first,
so that I can make meaningful progress without brute-forcing my inbox.

## Acceptance Criteria

1. **Given** the triage dashboard is populated
   **When** the user opens Ask Ernest
   **Then** the highest-priority category is visually emphasized
   **And** the user can quickly understand where to start.
2. **Given** the user chooses the highest-priority category
   **When** they move from dashboard to category list to email detail
   **Then** the flow preserves a coherent “what matters first” hierarchy
   **And** the user can move through important messages without losing orientation.
3. **Given** the user finishes reviewing an email or a set of emails in a priority category
   **When** they return to the category or summary context
   **Then** the product preserves clear continuity
   **And** the user can continue triage without feeling reset or lost.
4. **Given** the user is triaging priority email
   **When** the category, list, or detail states update during use
   **Then** the product uses calm, non-disruptive feedback and state transitions
   **And** normal progress does not interrupt the triage flow.
5. **Given** the product is used on iPhone and Mac
   **When** the user works through priority content
   **Then** each platform preserves the same priority-first mental model
   **And** uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** the priority-first flow is implemented
   **Then** navigation order, visual emphasis, VoiceOver comprehension, and keyboard accessibility where relevant all support clear triage progression.
7. **Given** the triage system surfaces important email prominently
   **When** the user completes a pass through currently important email
   **Then** they are left in a state that makes lower-priority follow-up possible later
   **And** the product reinforces the feeling of progress rather than inbox chaos.

## Tasks / Subtasks

- [ ] Strengthen priority-first orchestration across dashboard, category detail, and email detail (AC: 1, 2, 3, 5, 7)
  - [ ] Define or refine feature state that preserves the currently emphasized triage path.
  - [ ] Maintain continuity when moving between summary, category, and detail surfaces.
  - [ ] Ensure return navigation lands the user in an understandable place.
- [ ] Implement clear priority emphasis and continuity cues (AC: 1, 2, 3, 6)
  - [ ] Ensure the highest-priority category remains visually distinct.
  - [ ] Preserve category identity and current place in the triage journey.
  - [ ] Support accessible comprehension of emphasis and progression.
- [ ] Implement calm state updates during active triage (AC: 4)
  - [ ] Use inline, non-disruptive status changes where data refresh or local updates occur.
  - [ ] Avoid flow-breaking modal behavior for normal triage progress.
- [ ] Support coherent platform behavior on iPhone and Mac (AC: 5, 6)
  - [ ] Ensure touch-first iPhone progression and keyboard/mouse-first Mac progression both reinforce the same mental model.
  - [ ] Preserve navigation clarity across push/drill-in and multi-column workspace patterns.
- [ ] Add tests for triage continuity and priority flow (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for preserved priority emphasis and navigation continuity state.
  - [ ] UI tests for dashboard → category → email → return flow on iPhone and Mac.
  - [ ] Accessibility checks for emphasis semantics, navigation order, and keyboard/VoiceOver usability.

## Dev Notes

### Story Intent

This story completes the core Epic 2 experience by making the already-built pieces feel like one coherent triage pass rather than disconnected screens. The user should feel guided toward what matters first, able to move through important email efficiently, and able to return without losing context.

### Relationship to Earlier Epic 2 Stories

- Story 2.1 established the triage dashboard and top-level category summary.
- Story 2.2 established category drill-in.
- Story 2.3 established email detail reading.
- Story 2.4 established quick correction.
- Story 2.5 should integrate those pieces into a usable priority-first workflow that feels intentionally designed rather than merely navigable.

### Relevant Requirements

- Epic 2 exists so users can navigate triage, open categories, read email, and move through what matters first instead of brute-forcing the inbox. This story is the orchestration layer that fulfills that promise. [Source: _bmad-output/planning-artifacts/epics.md#Epic-2-Triage-Email-into-Clear-Categories-and-Act-on-Priority]
- This story supports FR10, FR11, FR12, FR13, FR14, FR15, FR16, FR17, and FR18 at a flow level by ensuring the system’s hierarchy is understandable and usable in sequence. [Source: _bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage]
- The PRD defines the key user outcome as quickly reaching inbox clarity across the canonical Email GPS categories, with priority-first triage helping users identify what needs attention and reach clarity within 5 minutes. [Source: _bmad-output/planning-artifacts/prd.md#User-Success] [Source: _bmad-output/planning-artifacts/prd.md#Measurable-Outcomes]
- UX explicitly defines the day-to-day flow as Summary → Section → Email Action, with highest-priority-first drilling and detail view as the main action surface. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Summary--Section--Email-Action] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Journey-Patterns]

### Architecture Compliance

- Do not create a new disconnected orchestration layer that duplicates feature responsibilities. Preserve feature-first boundaries and coordinate through clear interfaces/state transitions between `Features/TriageDashboard`, `Features/CategoryDetail`, and `Features/EmailDetail`. [Source: _bmad-output/planning-artifacts/architecture.md#Feature-Boundaries] [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping]
- Maintain feature-owned state and unidirectional data flow. If shared flow state is required, keep it explicit and minimal rather than introducing hidden mutable coordination. [Source: _bmad-output/planning-artifacts/architecture.md#Communication-Patterns]
- Preserve user-safe feedback and prefer inline progress/status over interruptive loading or modal UI. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]
- Keep all UI and state driven by unified internal models rather than provider-specific concepts. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### UX Guardrails

- Prioritize “what matters first” over generic mailbox browsing. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns]
- The highest-priority category should be easy to identify and should function as the natural entry into triage. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction]
- Preserve a calm, minimal, trust-building flow with strong spacing and hierarchy. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns] [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Feedback-Patterns]
- The user should feel helped, not managed; progress should feel tangible. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles]
- iPhone and Mac should preserve the same mental model while using different native interaction patterns. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Responsive-Strategy]

### Technical Requirements

- Native Swift + SwiftUI + SwiftData architecture remains the stack. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Local-first state continuity matters. Navigation and triage continuity should not depend on remote calls. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- Performance should support quick path-to-clarity and low-friction triage; avoid state handling that makes users wait unnecessarily between surfaces. [Source: _bmad-output/planning-artifacts/prd.md#Performance]
- Offline usefulness should remain intact for previously synced content as users move through the triage flow. [Source: _bmad-output/planning-artifacts/prd.md#Offline-Mode]

### Suggested File Targets

- `Features/TriageDashboard/` updates for priority emphasis and handoff state
- `Features/CategoryDetail/` updates for preserved list context and return continuity
- `Features/EmailDetail/` updates for context-preserving return behavior
- optional small shared flow-state coordinator only if needed and only if it does not violate feature boundaries
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for priority-emphasis persistence and return-path continuity. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for the priority-first journey across dashboard, category, detail, and back on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for navigation order, emphasis semantics, and VoiceOver/keyboard progression. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Scope Boundaries / Anti-Drift

- Do not add new provider-specific triage logic here.
- Do not expand into compose, reply, or advanced automation.
- Do not over-engineer a separate workflow engine if explicit feature-state coordination is sufficient.
- Do not redefine category taxonomy away from the UX/architecture source of truth.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/epics.md#Epic-2-Triage-Email-into-Clear-Categories-and-Act-on-Priority`
- `_bmad-output/planning-artifacts/prd.md#Inbox-Clarity--Triage`
- `_bmad-output/planning-artifacts/prd.md#User-Success`
- `_bmad-output/planning-artifacts/prd.md#Measurable-Outcomes`
- `_bmad-output/planning-artifacts/prd.md#Performance`
- `_bmad-output/planning-artifacts/prd.md#Offline-Mode`
- `_bmad-output/planning-artifacts/architecture.md#Feature-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Summary--Section--Email-Action`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Journey-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Navigation-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Chosen-Direction`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Emotional-Design-Principles`
- `_bmad-output/implementation-artifacts/2-4-quick-recategorization-and-correction.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 2.4 used as prior-story continuity source.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 2.5 as the orchestration slice that makes Epic 2 feel like a coherent triage workflow.
- Kept this focused on continuity, emphasis, and flow rather than adding net-new functional domains.
- Positioned this as the likely closing core story for the MVP-shaped Epic 2 triage path.

### File List

- `_bmad-output/implementation-artifacts/2-5-priority-first-triage-pass.md`
