# Story 5.6: Choose AI models per workflow and understand when remote AI is required

Status: ready-for-dev

## Story

As a user,
I want to choose which AI models Ernest uses for specific workflows and clearly understand when remote AI is required,
so that I can balance quality, privacy, and trust with more precision.

## Acceptance Criteria

1. **Given** the user opens the relevant model or workflow settings surface
   **When** configurable workflows are shown
   **Then** the product presents understandable model-selection options for supported workflows
   **And** the user can tell which choices are local, remote, or constrained by capability.
2. **Given** the user chooses a model for a specific workflow
   **When** the configuration is saved
   **Then** the selected model is associated with that workflow in a persistent and understandable way
   **And** the product preserves existing trust and permission boundaries.
3. **Given** a workflow requires a remote-capable model or remote execution path
   **When** the user reviews or uses that workflow
   **Then** the product clearly indicates that remote processing is required or likely
   **And** it does not hide the dependency.
4. **Given** the selected AI processing mode or remote permissions do not allow the chosen workflow/model path
   **When** the workflow is configured or invoked
   **Then** the product prevents disallowed remote usage
   **And** provides clear fallback, prompt, or limitation messaging as appropriate.
5. **Given** the product is used on iPhone and Mac
   **When** model-selection and remote-dependency information are shown
   **Then** both platforms preserve the same trust-sensitive mental model
   **And** each uses native interaction patterns appropriate to the device.
6. **Given** accessibility is required
   **When** model controls, workflow descriptions, and remote-dependency messaging are implemented
   **Then** they support readable hierarchy, VoiceOver clarity, understandable labels, and keyboard accessibility where relevant.
7. **Given** model selection and remote dependency affect trust-sensitive AI behavior
   **When** the user changes or uses these settings
   **Then** the resulting state remains grounded in approved runtime and trust/audit boundaries
   **And** the implementation preserves explicit user control over remote-capable behavior.

## Tasks / Subtasks

- [ ] Build workflow-level model-selection UI (AC: 1, 2, 5, 6)
  - [ ] Present supported workflow/model choices clearly.
  - [ ] Distinguish local-capable vs remote-capable options in understandable terms.
  - [ ] Persist workflow-model associations coherently on iPhone and Mac.
- [ ] Implement remote-dependency clarity in settings and runtime surfaces (AC: 1, 3, 4, 5, 6)
  - [ ] Indicate when a workflow depends on or likely requires remote AI.
  - [ ] Avoid hiding remote requirements behind vague labels.
  - [ ] Preserve calm, trust-preserving wording.
- [ ] Enforce compatibility with AI processing mode and remote permission settings (AC: 2, 4, 7)
  - [ ] Prevent configurations or invocations that would violate Local Only / Ask Every Time / Remote Allowed boundaries.
  - [ ] Provide fallback, prompt, or limitation handling where appropriate.
- [ ] Connect model-selection changes and important remote-dependency decisions to approved trust/audit boundaries (AC: 7)
  - [ ] Record meaningful model/workflow configuration changes.
  - [ ] Preserve user-control semantics in event capture.
- [ ] Add tests for model-selection and dependency-clarity behavior (AC: 1, 2, 3, 4, 5, 6, 7)
  - [ ] Feature tests for persistence, local/remote distinction, mode enforcement, and fallback behavior.
  - [ ] UI tests for model-selection and dependency messaging on iPhone and Mac.
  - [ ] Accessibility checks for labels, hierarchy, and focus behavior.

## Dev Notes

### Story Intent

This story gives advanced but still understandable control over AI behavior. Users should be able to tune which model Ernest uses for supported workflows while clearly seeing when they are opting into a remote-capable path. The product should make these choices feel precise and trustworthy—not mysterious or overly technical.

### Relationship to Earlier Work

- Story 5.1 established the high-level AI processing mode controls.
- Stories 5.2–5.5 established bounded agents, automations, and contextual integrations.
- Story 5.6 should refine that system with workflow-level model choice and explicit remote-dependency clarity.

### Relevant Requirements

- FR26: users can control which models are used for specific agent rules or workflows. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- FR28: users can understand when an AI capability depends on remote processing. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- FR24 and FR25 remain relevant because workflow model choice must respect remote-allowance and processing-mode settings. [Source: _bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting]
- PRD technical constraints require external AI usage to be explicit opt-in. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Architecture defines optional backend-assisted remote AI, provider-agnostic runtime behavior, and backend-mediated proxy routing for remote AI requests. [Source: _bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]

### Architecture Compliance

- Put user-facing model/workflow controls in the appropriate settings or agents surfaces, while keeping actual selection enforcement in approved runtime boundaries rather than UI-only logic. [Source: _bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping] [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Preserve provider-agnostic, model-agnostic runtime contracts while allowing configured model choice within supported abstractions. [Source: _bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries]
- Maintain local-first execution posture with backend-mediated remote routing only where the selected workflow/model path and permissions allow it. [Source: _bmad-output/planning-artifacts/architecture.md#Frontend--Client-Architecture] [Source: _bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns]
- Record meaningful configuration and remote-dependency decisions through local-first trust/audit capture. [Source: _bmad-output/planning-artifacts/architecture.md#Implementation-Handoff]
- Keep user-facing labels friendly while technical internals remain in lower layers. [Source: _bmad-output/planning-artifacts/architecture.md#Process-Patterns]

### UX Guardrails

- The distinction between local and remote processing must remain understandable to the user. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Architecture-Considerations]
- Remote dependence should be explicit rather than hidden. [Source: _bmad-output/planning-artifacts/prd.md#Implementation-Considerations]
- Advanced options should still feel approachable and not overwhelm mildly tech-savvy users. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges]
- The UI should remain calm, scannable, and Apple-native rather than a dense model-management console. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns]
- Accessibility must preserve understandable labels, hierarchy, and keyboard/focus clarity where relevant. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]

### Technical Requirements

- App stack remains native Swift + SwiftUI + SwiftData. [Source: _bmad-output/planning-artifacts/architecture.md#Selected-Starter-Native-SwiftUI-App-Foundation]
- Workflow-level model selection must integrate with local-first persistence and runtime enforcement paths. [Source: _bmad-output/planning-artifacts/architecture.md#Data-Architecture]
- AI processing modes, workflow model-selection persistence, remote dependency disclosure, and disallowed execution behavior must follow the trust/AI/entitlement contract artifact. [Source: _bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md]
- Disallowed remote usage must be prevented, not merely discouraged in UI copy. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]
- Fallback or prompt behavior must preserve manual or lower-capability paths where possible. [Source: _bmad-output/planning-artifacts/prd.md#Reliability]

### Suggested File Targets

- `Features/Settings/WorkflowModelSelectionView.swift` or equivalent settings surface
- `Features/Agents/` updates if workflow-level configuration lives near agents
- `Core/AIAgentRuntime/` enforcement for workflow/model selection
- `Integrations/LocalModelHarness/` and optional `Integrations/RemoteAIProxyClient/` integration through approved boundaries
- `Core/AuditTrust/` integration for configuration and remote-dependency decision capture
- related tests in feature-focused test structure

### Testing Requirements

- Add feature tests for workflow-model persistence, remote/local distinction, mode enforcement, and fallback/prompt behavior. [Source: _bmad-output/planning-artifacts/architecture.md#Test-Organization]
- Add UI tests for settings, model selection, and dependency messaging on iPhone and Mac. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Testing-Strategy]
- Include accessibility checks for descriptions, labels, and focus behavior. [Source: _bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy]
- Add trust tests ensuring disallowed remote-capable model paths cannot execute. [Source: _bmad-output/planning-artifacts/prd.md#Technical-Constraints]

### Scope Boundaries / Anti-Drift

- Do not build a full provider-management console here.
- Do not expose low-level model internals beyond what users need for meaningful choice.
- Do not duplicate AI processing mode semantics already defined in Story 5.1.
- Do not hide remote dependency behind optimistic labels that imply local execution.

### Project Structure Notes

- Align with the documented feature-first architecture even if the repository is still evolving.
- No `project-context.md` was found during discovery.
- No `sprint-status.yaml` was present, so this story is being created directly as a planning artifact.

### References

- `_bmad-output/planning-artifacts/prd.md#AI-Assistance--Drafting`
- `_bmad-output/planning-artifacts/prd.md#Technical-Constraints`
- `_bmad-output/planning-artifacts/prd.md#Technical-Architecture-Considerations`
- `_bmad-output/planning-artifacts/prd.md#Implementation-Considerations`
- `_bmad-output/planning-artifacts/prd.md#Reliability`
- `_bmad-output/planning-artifacts/architecture.md#Core-Architectural-Decisions`
- `_bmad-output/planning-artifacts/architecture.md#Requirements-to-Structure-Mapping`
- `_bmad-output/planning-artifacts/architecture.md#Architectural-Boundaries`
- `_bmad-output/planning-artifacts/architecture.md#Frontend--Client-Architecture`
- `_bmad-output/planning-artifacts/architecture.md#API--Communication-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Implementation-Handoff`
- `_bmad-output/planning-artifacts/architecture.md#Process-Patterns`
- `_bmad-output/planning-artifacts/architecture.md#Data-Architecture`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Key-Design-Challenges`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Visual-Patterns`
- `_bmad-output/planning-artifacts/ux-design-specification.md#Accessibility-Strategy`
- `_bmad-output/implementation-artifacts/0-1-trust-ai-entitlement-contracts.md`
- `_bmad-output/implementation-artifacts/5-1-ai-processing-mode-controls.md`

## Dev Agent Record

### Agent Model Used

pi

### Debug Log References

- Story 5.1 used as AI-mode continuity source.
- Stories 5.2–5.5 used as Epic 5 configuration context.
- No sprint-status.yaml found during discovery.
- Git history unavailable from current working directory because `.git` was not present here.

### Completion Notes List

- Created Story 5.6 for workflow-level model selection and remote-dependency clarity.
- Kept it focused on understandable user choice and honest remote-capability disclosure.
- Avoided duplicating higher-level AI mode behavior already defined in Story 5.1.
- Updated Story 5.6 through approved Correct Course proposal to reference the trust/AI/entitlement contract artifact.

### File List

- `_bmad-output/implementation-artifacts/5-6-model-selection-and-remote-dependency-clarity.md`
