---
project: ios
date: 2026-05-13
workflow: bmad-correct-course
mode: Incremental
trigger: implementation-readiness-doc-sync-cleanup
status: applied
approvedBy: Ben
approvedAt: 2026-05-13
appliedAt: 2026-05-13
scopeClassification: Minor
routedTo: Developer agent
---

# Sprint Change Proposal - Documentation Synchronization Cleanup

**Date:** 2026-05-13  
**Author:** Codex using `bmad-correct-course`  
**Source Assessment:** `_bmad-output/planning-artifacts/implementation-readiness-report-2026-05-13.md`

## 1. Issue Summary

The latest implementation readiness run marked the project `NEEDS WORK` because a small set of planning and story-note artifacts still contain stale wording after the prior approved course correction. The canonical PRD and canonical Linear stories are corrected, but the Linear epic definitions, the UX specification, and two story descriptions still reference older category vocabulary or older story summaries.

This is not a scope change, architecture change, or MVP reset. It is a source-of-truth synchronization cleanup so implementers do not see conflicting guidance.

## 2. Impact Analysis

### Epic Impact

No epic scope changes are required. The epic sequence, story set, and FR coverage remain valid.

- Epic 1 remains valid. Only the inline Story 1.2 summary in the [Ask Ernest Linear project](https://linear.app/ernest-app/project/ask-ernest-0810e2847d0a) needs to match [BEN-5](https://linear.app/ernest-app/issue/BEN-5/12-establish-a-trustworthy-local-app-foundation).
- Epic 2 remains valid. Only the inline Story 2.4 summary in the [Ask Ernest Linear project](https://linear.app/ernest-app/project/ask-ernest-0810e2847d0a) needs to match [BEN-17](https://linear.app/ernest-app/issue/BEN-17/24-reclassify-a-miscategorized-email-and-confirm-the-correction).
- Epic 4 remains the owner of correction-learning and audit semantics.
- Epic 5 and Epic 6 are unaffected.

### Story Impact

No new stories are required and no story should be removed. Two story-note files need wording updates:

- [BEN-16](https://linear.app/ernest-app/issue/BEN-16/21-show-the-triage-dashboard-and-category-summary-on-iphone-and-mac)
- [BEN-18](https://linear.app/ernest-app/issue/BEN-18/25-move-through-priority-email-first-in-a-focused-triage-flow)

### Artifact Conflicts

**PRD:** No change required. The PRD already uses the corrected Email GPS vocabulary and clarifies that user-defined/custom agents are a separate area.

**Architecture:** No change required. Architecture remains compatible with the corrected vocabulary.

**Epics:** Update stale UX and story-summary wording in [Ask Ernest Linear project](https://linear.app/ernest-app/project/ask-ernest-0810e2847d0a).

**UX Design:** Update stale transferable-pattern and navigation wording in `_bmad-output/planning-artifacts/ux-design-specification.md`.

## 3. Recommended Approach

Use **Direct Adjustment**.

Effort: Low  
Risk: Low  
Timeline impact: Negligible  

Rationale: The canonical implementation artifacts are already corrected. The remaining issue is inconsistent references in supporting planning/story-note text. A targeted doc patch keeps the existing plan intact and allows the next `IR` run to evaluate a synchronized artifact set.

Rollback is not useful because no implemented code exists to revert. MVP review is unnecessary because the corrected category and story-language model still supports the same MVP.

## 4. Detailed Change Proposals

### Proposal 1: Update the Linear epic UX-DR3

**File:** [Ask Ernest Linear project](https://linear.app/ernest-app/project/ask-ernest-0810e2847d0a)
**Section:** UX Design Requirements

OLD:

```markdown
UX-DR3: Implement the canonical top-level v1 categories as Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, Newsletters, and Other Agents, with the highest-priority category visually emphasized.
```

NEW:

```markdown
UX-DR3: Implement the canonical top-level v1 Email GPS categories as Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, and Newsletters, with the highest-priority category visually emphasized. Treat user-defined/custom agents as a separate agent area, not as a fixed top-level Email GPS category.
```

Rationale: `Other Agents` is a placeholder/user-defined agent area, not a fixed Email GPS category.

### Proposal 2: Update the Linear Story 2.4 summary

**File:** [Ask Ernest Linear project](https://linear.app/ernest-app/project/ask-ernest-0810e2847d0a)
**Section:** Story 2.4

OLD:

```markdown
So that I can fix mistakes immediately and teach Ernest what should happen next time.
```

NEW:

```markdown
So that I can fix visible triage mistakes immediately and keep my inbox organized.
```

Rationale: Story 2.4 should not claim correction-learning behavior that belongs to Epic 4.

### Proposal 3: Update the Linear Story 1.2 summary

**File:** [Ask Ernest Linear project](https://linear.app/ernest-app/project/ask-ernest-0810e2847d0a)
**Section:** Story 1.2

OLD:

```markdown
As a developer-facing platform outcome,
I want the app to use SwiftUI and SwiftData with clear module boundaries,
So that future user-facing features can be added consistently and safely.
```

NEW:

```markdown
As a user,
I want Ask Ernest's local app foundation to protect my email data and behave consistently on iPhone and Mac,
So that I can trust the product before connecting accounts or relying on AI assistance.
```

Rationale: Story 1.2 should present user value while retaining the implementation foundation work in the canonical story artifact.

### Proposal 4: Update UX transferable category example

**File:** `_bmad-output/planning-artifacts/ux-design-specification.md`  
**Section:** Transferable UX Patterns

OLD:

```markdown
- Use a **clear top-level bucket structure** similar to Things to anchor the inbox around a few primary views such as Today, Waiting On, Needs Reply, and FYI.
```

NEW:

```markdown
- Use a **clear top-level bucket structure** similar to Things to anchor the inbox around the canonical Email GPS categories while keeping room for user-defined/custom agent views outside the fixed category set.
```

Rationale: The UX inspiration should no longer point implementers back to older category shorthand.

### Proposal 5: Update UX navigation item

**File:** `_bmad-output/planning-artifacts/ux-design-specification.md`  
**Section:** Navigation

OLD:

```markdown
  - Other Agents
```

NEW:

```markdown
  - Custom Agents
```

Rationale: The navigation can include a user-defined agent area, but it should not present `Other Agents` as a fixed category.

### Proposal 6: Update Story 2.1 UX guardrail

**File:** [BEN-16](https://linear.app/ernest-app/issue/BEN-16/21-show-the-triage-dashboard-and-category-summary-on-iphone-and-mac)
**Section:** UX Guardrails

OLD:

```markdown
- Treat the locked UX direction and UX specification as canonical v1 category truth, not the older PRD shorthand terminology. Canonical top-level categories are: Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, Newsletters, and Other Agents.
```

NEW:

```markdown
- Treat the corrected PRD, locked UX direction, and UX specification as canonical v1 category truth, not older shorthand terminology. Canonical top-level Email GPS categories are: Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, and Newsletters. User-defined/custom agents belong in a separate agent area, not in the fixed category set.
```

Rationale: Story 2.1 drives the dashboard category implementation and must use the corrected category contract.

### Proposal 7: Update Story 2.5 relevant requirement note

**File:** [BEN-18](https://linear.app/ernest-app/issue/BEN-18/25-move-through-priority-email-first-in-a-focused-triage-flow)
**Section:** Relevant Requirements

OLD:

```markdown
- The PRD defines the key user outcome as quickly understanding what needs attention now, what is waiting on others, what needs a reply, and what is FYI, with inbox clarity within 5 minutes.
```

NEW:

```markdown
- The PRD defines the key user outcome as quickly reaching inbox clarity across the canonical Email GPS categories, with priority-first triage helping users identify what needs attention and reach clarity within 5 minutes.
```

Rationale: Remove stale `FYI` shorthand and align the story note with the corrected PRD category vocabulary.

## 5. Implementation Handoff

Scope classification: **Minor**

Route to: **Developer agent for direct implementation**

Deliverables:

1. Apply the seven text-only edits above.
2. Mark this proposal `approved` once Ben approves it.
3. Mark this proposal `applied` after edits are complete.
4. Rerun implementation readiness (`IR`) and expect the remaining doc-sync findings to clear.

Success criteria:

- No remaining `Other Agents` references that treat it as a fixed top-level Email GPS category.
- No remaining Story 1.2 developer-facing summary in the Linear epic definitions.
- No remaining Story 2.4 summary claiming Ernest learned from the immediate correction.
- No remaining Today / Waiting On / Needs Reply / FYI transferable-pattern guidance.
