# Implementation Contract: Trust, AI, and Entitlement Boundaries

Status: ready-for-dev-reference

## Scope

This contract defines implementation-ready shapes for trust-sensitive boundaries shared by multiple ready-for-dev stories:

- audit event payloads
- correction-learning signals
- AI runtime and model-selection boundaries
- entitlement capability checks

This is an enabling contract, not a new epic. It should be referenced by stories that implement correction, audit history, AI mode/model selection, remote AI routing, or plan-limit behavior.

## Audit Event Contract

Audit events are local-first append-only records used to explain trust-sensitive actions to the user and to support later sync where applicable.

### Required Fields

| Field | Required | Notes |
| ----- | -------- | ----- |
| `id` | Yes | Stable local identifier for the audit event. |
| `eventType` | Yes | Domain event name using camelCase dot notation, such as `mail.categoryChanged` or `agent.learningSignalRecorded`. |
| `occurredAt` | Yes | Timestamp for when the action occurred or was attempted. |
| `actor` | Yes | One of `user`, `agent`, or `system`. |
| `accountId` | When applicable | Internal account identifier, never raw provider credentials. |
| `messageId` | When applicable | Internal message identifier. |
| `threadId` | When applicable | Internal thread identifier. |
| `sourceCategoryId` | When applicable | Category before the action. |
| `targetCategoryId` | When applicable | Category after the action. |
| `responsibleAgentId` | When applicable | Agent responsible for the action or suggestion. |
| `responsibleModelId` | When applicable | Model used for trust-sensitive AI output or decision. |
| `responsibleRuleId` | When applicable | Rule or workflow responsible for the action. |
| `userVisibleSummary` | Yes | Friendly summary suitable for audit UI. |
| `technicalMetadata` | Optional | Structured diagnostic metadata for logs/debugging only. Must not be displayed raw to users. |
| `status` | Yes | One of `succeeded`, `failed`, `partial`, or `unresolved`. |

### Immutability Rules

- Audit events are append-only after creation.
- Corrections to an audit event must be represented by a new event that references the earlier event.
- UI may filter, group, or summarize audit events, but it must not imply complete history when local records are partial or unavailable.
- Raw provider errors, model prompts, and sensitive message contents must not be exposed in `userVisibleSummary`.

## Correction-Learning Signal Contract

Correction-learning signals are structured records that allow Ernest to learn from user corrections without requiring a heavy training workflow.

### Required Fields

| Field | Required | Notes |
| ----- | -------- | ----- |
| `id` | Yes | Stable local identifier for the signal. |
| `createdAt` | Yes | Timestamp for signal creation. |
| `sourceMessageId` | Yes | Internal message identifier. |
| `sourceThreadId` | Optional | Internal thread identifier when available. |
| `sourceCategoryId` | Yes | Original category before correction. |
| `targetCategoryId` | Yes | User-selected category after correction. |
| `accountId` | Yes | Internal account identifier. |
| `userId` | Optional | Local user/profile identifier if the app has one. |
| `correctionReason` | Optional | User-supplied or UI-derived reason, if collected. |
| `auditEventId` | Yes | Link to the audit event representing the correction. |
| `captureStatus` | Yes | One of `recorded`, `failed`, or `deferred`. |

### Allowed V1 Learning Claims

Allowed:

- "Correction saved."
- "Ernest will use this signal to improve future categorization."
- "We could not save the learning signal. Your category change was still applied."

Not allowed:

- "Ernest has learned this permanently."
- "This will always be categorized correctly in the future."
- Any claim that implies learning occurred when `captureStatus` is `failed`.

### Failure Semantics

- A failed learning-signal capture must not automatically roll back the visible category move.
- The user-facing result must distinguish between "email moved" and "learning signal saved."
- If the move fails, no successful learning claim may be shown.

## AI Runtime and Model Selection Contract

AI behavior must preserve the local-first trust model and explicit remote-processing boundaries.

### Processing Modes

| Mode | Behavior |
| ---- | -------- |
| `localOnly` | Remote AI execution is disallowed. Workflows requiring remote AI must be blocked or downgraded with clear messaging. |
| `askEveryTime` | The user must explicitly approve each workflow crossing into remote AI. Approval is scoped to the attempted action unless the user changes mode. |
| `remoteAllowed` | Remote AI may be used for approved workflows, subject to entitlement and model-selection rules. |

### Workflow Model Selection

Workflow-level model selection records must include:

- `workflowId`
- `selectedModelId`
- `requiresRemote`
- `processingModeAtSelection`
- `updatedAt`
- `updatedBy`

### Remote Dependency Disclosure

When a workflow requires remote AI:

- The UI must state that remote processing is required before execution.
- The UI must explain what happens if remote AI is not allowed.
- The runtime must enforce the selected processing mode; UI-only gating is insufficient.

### Disallowed Execution Behavior

If a selected workflow/model path is not allowed by processing mode or entitlement:

- The workflow must not execute remotely.
- The user must see a clear blocked or fallback state.
- An audit event should be recorded when the blocked decision is trust-sensitive.

## Entitlement Capability Contract

Entitlement checks define which product capabilities are available under current plan state. For v1, these checks may be local product-state rules rather than full backend billing enforcement.

### Capability States

| State | Meaning |
| ----- | ------- |
| `available` | The capability can be used now. |
| `limited` | The capability can be used within a current quota or reduced behavior. |
| `upgradeRequired` | The capability requires a paid plan. |
| `unavailable` | The capability is not currently available for a non-plan reason. |
| `unknown` | Entitlement state cannot be resolved; UI must avoid false promises. |

### Required Capability Checks

- one connected account on the free tier
- multiple connected accounts behind upgrade
- free-tier agent count limit
- free-tier approved-tool limit
- advanced AI or stronger remote AI behind upgrade
- model/workflow paths that require both entitlement and remote-AI permission

### Blocked-State Rendering Rules

- Plan-limit blocked states must be distinguishable from technical failures.
- Upgrade messaging should explain value without implying pressure or false urgency.
- If backend billing enforcement is not implemented yet, UI must not imply stronger billing guarantees than exist.
- Entitlement decisions should come from a coherent source of truth, not scattered conditionals in feature views.

## Stories That Must Reference This Contract

- `2-4-quick-recategorization-and-correction.md`
- `4-2-correction-learning-signals.md`
- `4-3-audit-log-timeline.md`
- `5-6-model-selection-and-remote-dependency-clarity.md`
- `6-2-enforce-free-tier-capability-limits.md`

## Source Context

- `_bmad-output/planning-artifacts/architecture.md`
- `_bmad-output/planning-artifacts/implementation-readiness-report-2026-05-13.md`
- `_bmad-output/planning-artifacts/sprint-change-proposal-2026-05-13.md`
