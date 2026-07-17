---
project: ios
date: 2026-05-13
workflow: bmad-correct-course
mode: Incremental
trigger: implementation-readiness-report-needs-work
status: applied
approvedBy: Ben
approvedAt: 2026-05-13 19:04 CDT
appliedAt: 2026-05-13
scopeClassification: Moderate
routedTo: Product Owner / Developer agents
---

# Sprint Change Proposal - ios

**Date:** 2026-05-13  
**Author:** Codex using `bmad-correct-course`  
**Source Assessment:** `_bmad-output/planning-artifacts/implementation-readiness-report-2026-05-13.md`

## 1. Issue Summary

The implementation readiness assessment marked the planning set as `NEEDS WORK` before Phase 4 implementation. The issue is not a failed implementation or strategic pivot. It is a readiness-gate finding that several artifacts are close to implementation-ready but contain story-quality and contract-definition gaps that could create implementation drift.

The triggering evidence is the readiness report finding that:

1. Story 1.2 is explicitly developer-facing instead of user-facing.
2. Story 2.4 overlaps Epic 4 correction, learning, audit, and trust-recovery scope.
3. Several trust-sensitive stories depend on implementation contracts that the Architecture document identifies as future-detail items.
4. The PRD still uses older shorthand triage category language while UX and Architecture establish the Email GPS category model as canonical.

These issues do not require a PRD reset, epic removal, rollback, or MVP scope reduction. They require targeted artifact cleanup before sprint planning.

## 2. Impact Analysis

### Epic Impact

**Epic 1: Connect Accounts and Reach a First Useful Inbox**

Epic 1 can still be completed as planned. The only required change is to reframe Story 1.2 so the story expresses user value while retaining the necessary greenfield foundation work.

**Epic 2: Triage Email into Clear Categories and Act on Priority**

Epic 2 can still be completed as planned, but Story 2.4 should be narrowed. Epic 2 should own the immediate triage correction action: moving a miscategorized email, updating visible state, confirming success, and preserving retry intent.

**Epic 4: Correct Ernest and Build Trust Through Learning**

Epic 4 should remain the canonical owner of structured learning signals, audit semantics, trust recovery, and user-facing claims that Ernest learned from a correction.

**Epic 5: Configure Agents, AI Modes, and Helpful Automations**

Epic 5 remains valid, but Story 5.6 should consume a concrete AI runtime and model-selection contract before implementation.

**Epic 6: Upgrade to Advanced Capability and Expanded Account Access**

Epic 6 remains valid, but Story 6.2 should consume a concrete entitlement capability contract before implementation.

### Story Impact

Stories requiring direct updates:

- [BEN-5](https://linear.app/ernest-app/issue/BEN-5/12-establish-a-trustworthy-local-app-foundation)
- [BEN-17](https://linear.app/ernest-app/issue/BEN-17/24-reclassify-a-miscategorized-email-and-confirm-the-correction)
- `_bmad-output/planning-artifacts/prd.md`

New enabling artifact proposed:

- [Trust, AI, and Entitlement Boundaries](https://linear.app/ernest-app/document/trust-ai-and-entitlement-boundaries-5b570692c640)

Stories that should reference the new contract artifact before implementation:

- [BEN-17](https://linear.app/ernest-app/issue/BEN-17/24-reclassify-a-miscategorized-email-and-confirm-the-correction)
- [BEN-26](https://linear.app/ernest-app/issue/BEN-26/42-turn-user-corrections-into-structured-learning-signals)
- [BEN-25](https://linear.app/ernest-app/issue/BEN-25/43-review-a-timeline-of-ai-and-user-directed-actions)
- [BEN-35](https://linear.app/ernest-app/issue/BEN-35/56-choose-ai-models-per-workflow-and-understand-when-remote-ai-is)
- [BEN-38](https://linear.app/ernest-app/issue/BEN-38/62-enforce-free-tier-limits-on-agents-tools-and-advanced-ai-capability)

### Artifact Conflicts

**PRD**

The PRD uses older shorthand triage language such as `Today / Waiting On / Needs Reply / FYI`. UX and Architecture define the v1 category truth as Email GPS categories. This creates documentation drift.

**Architecture**

The Architecture document is directionally correct but lists several details as future enhancements:

- concrete GraphQL schema definitions
- exact audit event payload schema
- exact AI harness protocol signatures
- detailed background scheduling heuristics

The immediate course correction does not require rewriting Architecture. It requires adding a focused implementation contract artifact that downstream stories can reference.

**UX Design**

UX is mostly aligned, but wording should be interpreted carefully: `Other Agents` is not a fixed first-class category. It is an area or placeholder for user-defined/custom agents.

### Technical Impact

No code rollback or architecture replacement is needed. The technical impact is a moderate planning cleanup:

- clarify story ownership boundaries
- define trust-sensitive data contracts before implementation
- prevent duplicate learning/audit behavior across Epics 2 and 4
- prevent scattered entitlement logic across features

## 3. Recommended Approach

**Selected path:** Direct Adjustment

Direct Adjustment is viable because the underlying PRD, UX, Architecture, and epic structure are sound. All 63 PRD functional requirements are covered by epics, and no critical epic dependency or MVP viability issue was found.

**Effort estimate:** Low to medium  
**Risk level:** Low  
**Timeline impact:** Small; should be completed before sprint planning.

### Alternatives Considered

**Potential Rollback**

Not viable. No implementation work has failed, and no completed story needs to be reverted.

**PRD MVP Review**

Not needed. The MVP remains achievable. The issue is artifact precision, not product scope.

**New Epic**

Not needed. The proposed contract artifact is an implementation-enabling document, not a new user-value epic.

## 4. Detailed Change Proposals

### Proposal 1: Reframe Story 1.2 Around User Value

**Artifact:** [BEN-5](https://linear.app/ernest-app/issue/BEN-5/12-establish-a-trustworthy-local-app-foundation)
**Sections:** Story, Acceptance Criteria, Story Intent

**OLD**

```markdown
As a developer-facing platform outcome,
I want the app to use SwiftUI and SwiftData with clear module boundaries,
so that future user-facing features can be added consistently and safely.
```

**NEW**

```markdown
As a user,
I want Ask Ernest's local app foundation to protect my email data and behave consistently on iPhone and Mac,
so that I can trust the product before connecting accounts or relying on AI assistance.
```

**Rationale**

This keeps necessary greenfield foundation work while making the story express user value: privacy, trust, platform consistency, and readiness for a safe first inbox.

**Implementation Notes**

- Keep technical tasks for SwiftUI, SwiftData, module boundaries, persistence, provider isolation, and AI runtime separation.
- Rewrite acceptance criteria so the observable outcomes are tied to trust, platform consistency, secure local foundation, and first-inbox readiness.
- Remove wording that presents the story as a purely developer-facing platform outcome.

### Proposal 2: Narrow Story 2.4 to Immediate Recategorization

**Artifact:** [BEN-17](https://linear.app/ernest-app/issue/BEN-17/24-reclassify-a-miscategorized-email-and-confirm-the-correction)
**Sections:** Story, Acceptance Criteria, Tasks, Relevant Requirements, Testing Requirements

**OLD**

```markdown
As a user,
I want to quickly move a miscategorized email into the correct category,
so that I can fix mistakes immediately and teach Ernest what should happen next time.
```

**NEW**

```markdown
As a user,
I want to quickly move a miscategorized email into the correct category,
so that I can fix visible triage mistakes immediately and keep my inbox organized.
```

**OLD**

```markdown
4. Given a user corrects a miscategorized email
   When the action is processed
   Then the product records the correction in a way that can support Ernest learning from user preference over time
   And the user is not forced through a complex training flow in v1.
```

**NEW**

```markdown
4. Given a user recategorizes an email
   When the action is completed
   Then the product emits the minimum correction event needed for later trust and learning workflows
   And the user-facing flow does not claim Ernest has learned from the correction yet.
```

**Rationale**

Epic 2 should own immediate triage usability. Epic 4 should own structured learning signals, audit semantics, explanation, and recovery. This prevents duplicate implementation or premature user-facing learning claims.

**Implementation Notes**

- Keep move, source/destination update, confirmation, failure, retry, platform, and accessibility behavior in Story 2.4.
- Remove claims that Story 2.4 directly advances FR42, FR43, or FR48 beyond a minimal event hook.
- Move learning and audit claims to Epic 4 stories, especially Story 4.2 and Story 4.3.

### Proposal 3: Add Trust, AI, and Entitlement Contract Artifact

**New Artifact:** [Trust, AI, and Entitlement Boundaries](https://linear.app/ernest-app/document/trust-ai-and-entitlement-boundaries-5b570692c640)

**Purpose**

Define implementation-ready shapes for trust-sensitive boundaries that several ready-for-dev stories assume but the Architecture document leaves as future detail.

**Proposed Contents**

```markdown
# Implementation Contract: Trust, AI, and Entitlement Boundaries

## Scope

This contract defines implementation-ready shapes for:
- audit event payloads
- correction-learning signals
- AI runtime and model-selection boundaries
- entitlement capability checks

## Audit Event Contract

Define:
- event id
- event type
- occurredAt
- actor: user / agent / system
- affected mail/account/category ids
- responsible agent/model/rule where relevant
- user-visible summary
- technical metadata for logs only
- append-only immutability rules

## Correction-Learning Signal Contract

Define:
- source message/category
- target category
- correction reason if supplied
- timestamp
- user/account context
- relationship to audit event
- allowed v1 learning claims
- failure semantics

## AI Runtime and Model Selection Contract

Define:
- local only / ask every time / remote allowed behavior
- workflow-level model selection persistence
- remote dependency disclosure
- denied/disallowed execution behavior
- audit requirements for trust-sensitive model decisions

## Entitlement Capability Contract

Define:
- free vs paid capability states
- one-account free-tier rule
- agent/tool/advanced-AI limit checks
- blocked-state rendering rules
- explicit distinction between local product limits and backend billing enforcement
```

**Affected Stories**

- [BEN-17](https://linear.app/ernest-app/issue/BEN-17/24-reclassify-a-miscategorized-email-and-confirm-the-correction)
- [BEN-26](https://linear.app/ernest-app/issue/BEN-26/42-turn-user-corrections-into-structured-learning-signals)
- [BEN-25](https://linear.app/ernest-app/issue/BEN-25/43-review-a-timeline-of-ai-and-user-directed-actions)
- [BEN-35](https://linear.app/ernest-app/issue/BEN-35/56-choose-ai-models-per-workflow-and-understand-when-remote-ai-is)
- [BEN-38](https://linear.app/ernest-app/issue/BEN-38/62-enforce-free-tier-limits-on-agents-tools-and-advanced-ai-capability)

**Rationale**

This avoids implementation drift in trust-sensitive systems without creating a new epic or changing MVP scope.

### Proposal 4: Normalize PRD Category Vocabulary

**Artifact:** `_bmad-output/planning-artifacts/prd.md`  
**Sections:** Success Criteria, Product Scope, MVP Feature Set, and top-level triage bucket references

**OLD examples**

```markdown
Today / Waiting On / Needs Reply / FYI
```

```markdown
what needs attention now
what is waiting on others
what needs a reply
what is FYI
```

**NEW**

```markdown
canonical v1 Email GPS categories: Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, and Newsletters, with a separate user-defined agent area for custom or additional agents.
```

**Rationale**

This aligns PRD terminology with UX and Architecture while clarifying that `Other Agents` is not a fixed category. It is a placeholder or area for user-defined agents.

## 5. Implementation Handoff

### Change Scope Classification

**Moderate**

The change does not require strategic replanning, but it does require backlog/story artifact updates before implementation. Product Owner / Developer coordination is appropriate.

### Handoff Recipients

**Product Owner / Developer agents**

Responsibilities:

- Update Story 1.2 with user-value framing.
- Update Story 2.4 to narrow scope and remove premature learning/audit ownership.
- Create the trust/AI/entitlement contract artifact.
- Update dependent stories to reference the contract artifact.
- Normalize PRD category vocabulary.
- Re-run story validation or readiness validation before sprint planning.

### Success Criteria

The course correction is successful when:

1. Story 1.2 is no longer developer-facing.
2. Story 2.4 owns immediate recategorization only.
3. Epic 4 owns structured learning, audit, and trust recovery.
4. Trust, AI, and entitlement contracts exist as a referenceable artifact.
5. PRD category language matches the canonical UX/Architecture direction.
6. Sprint planning can proceed without the `NEEDS WORK` findings recurring.

## 6. Checklist Completion Summary

| Checklist Section | Status | Notes |
| ----------------- | ------ | ----- |
| 1. Understand Trigger and Context | Done | Trigger is readiness report `NEEDS WORK`. |
| 2. Epic Impact Assessment | Done | No epic removal, addition, or reorder required. |
| 3. Artifact Conflict and Impact Analysis | Done | PRD, stories, and contract detail affected. |
| 4. Path Forward Evaluation | Done | Direct Adjustment selected. |
| 5. Sprint Change Proposal Components | Done | Proposal drafted with four approved edit proposals. |
| 6. Final Review and Handoff | Done | Ben approved the proposal for implementation. Linear is now authoritative for sprint state and requires a current cycle. |

## 7. Approval and Routing

**Approval:** Approved by Ben on 2026-05-13.

**Application Status:** Approved changes applied to planning and implementation artifacts on 2026-05-13.

**Scope Classification:** Moderate

**Routed To:** Product Owner / Developer agents

**Handoff Responsibilities:**

- Product Owner / Developer agents should apply the approved artifact edits before sprint planning.
- Developer agent should not begin dependent stories until the trust, AI, and entitlement contract artifact exists.
- After edits are applied, re-run story validation or implementation readiness validation before sprint planning.

**Applied Artifacts:**

- `_bmad-output/planning-artifacts/prd.md`
- [Trust, AI, and Entitlement Boundaries](https://linear.app/ernest-app/document/trust-ai-and-entitlement-boundaries-5b570692c640)
- [BEN-5](https://linear.app/ernest-app/issue/BEN-5/12-establish-a-trustworthy-local-app-foundation)
- [BEN-17](https://linear.app/ernest-app/issue/BEN-17/24-reclassify-a-miscategorized-email-and-confirm-the-correction)
- [BEN-26](https://linear.app/ernest-app/issue/BEN-26/42-turn-user-corrections-into-structured-learning-signals)
- [BEN-25](https://linear.app/ernest-app/issue/BEN-25/43-review-a-timeline-of-ai-and-user-directed-actions)
- [BEN-35](https://linear.app/ernest-app/issue/BEN-35/56-choose-ai-models-per-workflow-and-understand-when-remote-ai-is)
- [BEN-38](https://linear.app/ernest-app/issue/BEN-38/62-enforce-free-tier-limits-on-agents-tools-and-advanced-ai-capability)
