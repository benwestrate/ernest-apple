---
stepsCompleted:
  - "step-01-init"
  - "step-02-discovery"
  - "step-02b-vision"
  - "step-02c-executive-summary"
  - "step-03-success"
  - "step-04-journeys"
  - "step-05-domain"
  - "step-06-innovation"
  - "step-07-project-type"
  - "step-08-scoping"
  - "step-09-functional"
  - "step-10-nonfunctional"
  - "step-11-polish"
inputDocuments:
  - "_bmad-output/planning-artifacts/product-brief-ios.md"
  - "_bmad-output/planning-artifacts/product-brief-ios-distillate.md"
documentCounts:
  briefCount: 2
  researchCount: 0
  brainstormingCount: 0
  projectDocsCount: 0
classification:
  projectType: "mobile app + desktop app"
  domain: "general (consumer productivity / communication)"
  complexity: "high"
  projectContext: "greenfield"
workflowType: 'prd'
---

# Product Requirements Document - ios

**Author:** Ben
**Date:** 2026-04-30

## Executive Summary

Ask Ernest is a private, AI-native email client for iPhone and Mac for busy professionals burdened by email volume, noise, and response friction. It reduces the cognitive load of email by surfacing what matters, suppressing what does not, and helping users respond faster with confidence. The goal is to turn email from mental overhead into a calm, useful workflow users trust.

The core outcome is immediate inbox clarity. Users open Ask Ernest and quickly understand their email through the canonical v1 Email GPS categories: Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, and Newsletters, with a separate user-defined agent area for custom or additional agents. By combining prioritization, follow-up detection, task extraction, category-based triage, and AI-assisted drafting, Ask Ernest offloads cognitive work users currently manage manually.

Ask Ernest is a greenfield product with high complexity. It is a full cross-account email client for Gmail, Outlook, and IMAP on iPhone and Mac, built around privacy-sensitive AI behavior, bounded agent actions, and user trust. It must never send or fully delete email without explicit permission.

### What Makes This Special

Ask Ernest combines beautifully simple user experience with genuinely useful AI. Users do not just want AI features inside email; they want an assistant that lives in their inbox and meaningfully reduces burden. The differentiating moment is when users realize the AI is no longer just suggesting features, but acting like a trusted assistant within clear boundaries.

This position is strengthened by three qualities: Apple-first design, local-first AI with configurable remote AI policies, and a trust model centered on explicit user control. Ask Ernest should feel like having an executive assistant without having to train one.

## Project Classification

- **Project Type:** mobile app + desktop app
- **Domain:** general (consumer productivity / communication)
- **Complexity:** high
- **Project Context:** greenfield

## Success Criteria

### User Success

Users experience Ask Ernest as an immediate reduction in email burden. Email is separated into logical labels or buckets so important messages are surfaced prominently while less important messages are grouped into separate categories. The core “aha” moment is realizing they spend less time on email because the app creates clarity for them.

A primary usability target for v1 is reaching **inbox clarity within 5 minutes of opening the app**. Inbox clarity means users can quickly understand email through the canonical v1 Email GPS categories:
- Your Name / For You
- To Respond
- Review
- Responded
- Waiting On
- Receipts / Financials
- Newsletters

The product may also provide a separate user-defined agent area for custom or additional agents, but that area is not a fixed top-level Email GPS category.

### Business Success

Business success begins when users deepen usage rather than treat Ask Ernest as a novelty. The strongest early commercial signal is demand to upgrade for **more agents**, **more advanced triage workflows**, and **remote model access**.

A key business validation indicator is that users actively enhance their workflows with more complex triage systems, showing Ask Ernest is becoming a system worth investing in rather than a lightweight helper.

### Technical Success

Ask Ernest must establish trust through strict privacy and safety guarantees. Email must never be stored unencrypted at rest, and the agent must never send email on the user’s behalf without explicit permission.

The AI system must also be:
- **quick** enough to support a low-friction inbox workflow
- **accurate** enough that surfaced priorities are consistently useful
- **correctable** so users can adjust the system and teach it their preferences over time

### Measurable Outcomes

Potential measurable outcomes for v1 include:
- users reach inbox clarity within **5 minutes**
- important emails are surfaced prominently in the correct bucket
- lower-priority emails are grouped into separate categories rather than mixed with urgent items
- users adopt corrective interactions that improve future triage behavior
- paid conversion is driven by demand for additional agents, more nuanced triage, and stronger AI capabilities

## Product Scope

### MVP - Minimum Viable Product

The MVP should prove that Ask Ernest can reduce the burden of email through a trusted, assistant-like experience. Core MVP scope includes:
- full email client experience on **iPhone and Mac**
- support for **Gmail, Outlook, and IMAP**
- unified cross-account view
- canonical v1 Email GPS category clarity: Your Name / For You, To Respond, Review, Responded, Waiting On, Receipts / Financials, and Newsletters, with a separate user-defined agent area for custom or additional agents
- logical bucketing of important vs non-important email
- inbox prioritization
- follow-up suggestions
- task extraction
- auto-triage into categories
- AI-assisted drafting
- strict permission boundaries around sending email
- encrypted storage at rest
- user-correctable AI behavior

### Growth Features (Post-MVP)

Post-MVP growth should make Ask Ernest more powerful and customizable:
- more agents
- more complex and nuanced triage systems
- more external tools and integrations
- remote-model upgrades
- richer workflow enhancement for power users
- broader assistant behaviors across more email categories

### Vision (Future)

If successful, Ask Ernest expands from an email client into a broader personal assistant system. Email is the wedge; the long-term vision is a trusted AI agent that helps users offload more communication and coordination work across life and work.

## User Journeys

### 1. Busy Professional — Core Success Path

We meet this user in a familiar state of friction: they keep missing important emails or forgetting to follow up with clients because their inbox is overloaded. They want clarity about what matters and what does not.

Ask Ernest creates its first moment of relief through a calm, trustworthy interface that makes the user feel confident email has been categorized correctly. Instead of scanning chaos, the user sees a structured view of what deserves attention. The climactic moment comes when they realize they can get to the email that matters **within a minute of opening the app**.

Their new reality is that they no longer spend energy battling email before they can start real work. They move directly into the work the email requires.

### 2. Busy Professional — Edge Case / Recovery Path

In the failure scenario, Ernest miscategorizes an email and the user risks missing important information. This is a critical trust moment.

The recovery path must be immediate and intelligible: the user can tell Ernest where that type of email should go next time. This turns failure into learning. Correction must feel natural, fast, and confidence-restoring.

This journey reveals a core requirement: Ask Ernest needs clear misclassification recovery, user correction controls, and a feedback loop that improves future categorization.

### 3. Household Manager — Core Success Path

We meet this user drowning in marketing email while important household messages, especially bill-related email, risk being missed. Their need is practical daily life management: action-worthy email must be clearly visible.

Ask Ernest creates relief by making the user feel they are in safe hands and that email will be categorized correctly. The product reduces scanning burden and separates noise from obligations. The climactic moment comes when the user realizes they no longer need to worry about missing important household email.

Their new reality is cognitive freedom. The mental space once reserved for remembering to “deal with email later” disappears, and they can focus on more meaningful parts of life such as kids or hobbies.

### 4. Persona Variants

- **Executive/founder** is a higher-stakes variation of the busy professional journey, with more sensitivity to missed opportunities, delayed follow-ups, and VIP communication.
- **Average person** is a lighter-intensity variation of the household manager journey, with similar needs around signal vs noise but less operational complexity.

### Journey Requirements Summary

These journeys reveal the need for:
- trustworthy categorization and logical bucketing
- prominent surfacing of important email
- clear separation of noise from action-worthy email
- fast path to clarity immediately after opening the app
- misclassification recovery and correction
- learning from user corrections over time
- strong trust signals in both UI and AI behavior

## Domain-Specific Requirements

### Compliance & Regulatory

- No formal regulated-industry compliance requirement has been identified.
- The product should still behave like a **trust-sensitive communication domain** product, where user consent and data handling rules are product-critical.

### Technical Constraints

- **No email may ever be sent without the user’s express permission.**
- External AI usage must be an **explicit user opt-in** capability before it is ever enabled.
- External AI usage is expected to be a **paid upgrade**, and users should be able to control which models and agent rules use external inference.
- All stored email must be **encrypted at rest**.
- Email should be **decrypted only at runtime within the client**.
- The system must maintain a **complete and thorough audit log** whenever AI manipulates or changes information or takes an action for the user.

### Integration Requirements

- No additional domain-specific integration requirement has been identified beyond general product integrations elsewhere in the PRD.

### Risk Mitigations

- A core trust risk is **AI getting something wrong**, especially in categorization or prioritization.
- Trust depends less on perfect accuracy than on **easy correction**.
- The product must make it simple for users to correct mistakes and teach Ernest what should happen next time.
- Users may extend grace to AI as they would a coworker, but only if mistakes are understandable, recoverable, and improvable over time.
- Auditability must make AI actions transparent and reviewable.

## Mobile App + Desktop App Specific Requirements

### Project-Type Overview

Ask Ernest is a native Apple-platform product launching on **iPhone and Mac**. It should be treated as a dual-surface native client with shared product principles across mobile and desktop. The implementation approach should prioritize native Apple-platform experiences over cross-platform abstraction.

Because trust, privacy behavior, and AI experience are central to the value proposition, platform-specific quality matters. The app is not merely a client wrapper around remote services; it is the trust surface where interface clarity, local behavior, and runtime privacy boundaries are essential.

### Technical Architecture Considerations

The product should support a meaningful **offline story** for local triage and on-device interaction while recognizing that access to larger remote models requires internet connectivity. This creates a hybrid architecture requirement:
- local capabilities must remain useful when offline
- remote AI capabilities must degrade gracefully without connectivity
- the distinction between local and remote processing must remain understandable to the user

The architecture must also support:
- multi-account email handling across Gmail, Outlook, and IMAP
- secure local storage and runtime decryption behavior
- clear separation between local AI workflows and externally processed AI workflows
- local auditability of AI actions and transformations

### Platform Requirements

- Native Apple-platform implementation for **iPhone and Mac**
- iPad explicitly out of scope for v1
- Product behavior should feel coherent across mobile and desktop while respecting platform-specific UX patterns
- Standard Apple platform compliance is sufficient for v1

### Device Permissions

Ask Ernest v1 should request only the permissions needed for core value:
- **Notifications** for local important-email alerts
- **Calendar access** for calendar-related agent behaviors and suggestions
- **Contacts access** for contact-aware prioritization or assistance
- **Files access** only when the user chooses to attach documents to email
- **Photos access** only when the user chooses to attach photos to email

This implies a just-in-time permission strategy rather than broad upfront permission collection.

### Offline Mode

The product should offer a useful offline mode for local experience and local intelligence. Users should still be able to access previously synced email, benefit from on-device organization, and use local AI capabilities where possible. Features dependent on larger remote models should clearly require connectivity and degrade gracefully when offline.

### Notification Strategy

For v1, Ask Ernest should use **local notifications** rather than push notifications. The first release should notify users about important email only when the client can determine importance from locally available data. Push notifications can be considered later if the product requires more immediate remote-triggered alerts.

### Implementation Considerations

Implementation should preserve the product’s trust posture by minimizing permissions, clearly separating optional capabilities from required ones, and making remote-model dependence explicit rather than hidden. Native responsiveness, explainable behavior, and permission clarity are functional requirements, not polish.

## Project Scoping & Phased Development

### MVP Strategy & Philosophy

**MVP Approach:** Experience-first MVP focused on proving that Ask Ernest can create trusted inbox clarity through human-level email categorization, elegant design, and seamless Apple-platform usage. The MVP is not trying to prove every part of the long-term assistant vision; it is trying to prove that users will trust Ernest to help them see what matters and act on it.

**Resource Requirements:** Time is the critical constraint. The MVP should stay tightly focused on the minimum differentiated experience rather than expand into adjacent features too early.

### MVP Feature Set (Phase 1)

**Core User Journeys Supported:**
- Busy professional gets fast clarity on what matters
- Busy professional corrects a miscategorized email and teaches Ernest for next time
- Household manager separates important obligations from noise and avoids missing critical email

**Must-Have Capabilities:**
- email categorization that feels close to human-level intelligence
- beautifully simple, low-friction user experience
- seamless mobile-to-desktop experience across iPhone and Mac
- unified cross-account inbox view
- logical buckets for important vs non-important email
- strong permission and trust boundaries
- local-first processing with clear limitations around external models
- correction loops that let users fix mistakes and improve future categorization
- local notifications for important email where determined on-device

### Post-MVP Features

**Phase 2 (Post-MVP):**
- push notifications
- iPad app
- more advanced workflow enhancement
- additional agents, tools, and remote-model options

**Phase 3 (Expansion):**
- broader personal-assistant behaviors beyond email
- richer ecosystem expansion
- more advanced automation across categories of life and work

### Risk Mitigation Strategy

**Technical Risks:** The riskiest technical assumption is that encrypted data can still support a fast, useful AI experience. Because server-side categorization and processing become much harder when all data remains encrypted, the product must validate that local-first or tightly controlled processing can still deliver strong utility.

**Market Risks:** The largest market risk is that frontier AI providers or major email platforms may build these capabilities into their own products. Ask Ernest must therefore differentiate through trust, bounded agents, Apple-first execution, and a more assistant-like experience.

**Resource Risks:** Time is the main constrained resource. If time becomes tighter than expected, preserve the differentiated core—categorization quality, trust, and experience—while delaying secondary platform and notification features.

## Functional Requirements

### Email Account & Inbox Management

- FR1: Users can connect multiple email accounts to Ask Ernest.
- FR2: Users can connect Gmail accounts to Ask Ernest.
- FR3: Users can connect Outlook accounts to Ask Ernest.
- FR4: Users can connect IMAP accounts to Ask Ernest.
- FR5: Users can view a unified cross-account inbox.
- FR6: Users can view email within Ask Ernest as a full email client.
- FR7: Users can compose and reply to email from within Ask Ernest.
- FR8: Users can attach files to outgoing email.
- FR9: Users can attach photos to outgoing email.

### Inbox Clarity & Triage

- FR10: Users can view email organized into clear high-level sections for triage.
- FR11: Users can see which email needs attention now.
- FR12: Users can see which email is waiting on others.
- FR13: Users can see which email needs a reply.
- FR14: Users can see which email is informational only.
- FR15: Users can have important email surfaced prominently.
- FR16: Users can have lower-priority email grouped into separate categories.
- FR17: Users can have email categorized into logical buckets.
- FR18: Users can receive AI-assisted inbox prioritization.
- FR19: Users can receive AI-assisted follow-up suggestions.
- FR20: Users can receive AI-extracted tasks from email.
- FR21: Users can have email auto-triaged into categories.

### AI Assistance & Drafting

- FR22: Users can receive AI-assisted draft replies for email.
- FR23: Users can use Ask Ernest with local-first AI assistance.
- FR24: Users can choose whether external AI models are allowed for their account or workflow.
- FR25: Users can set AI processing preferences such as Local Only, Ask Every Time, or Remote Allowed.
- FR26: Users can control which models are used for specific agent rules or workflows.
- FR27: Users can access stronger remote AI capabilities as an optional premium capability.
- FR28: Users can understand when an AI capability depends on remote processing.

### Agent Workflows

- FR29: Users can use predefined agent templates for common categories of email.
- FR30: Users can customize predefined agents.
- FR31: Users can create custom agents for specific categories of email.
- FR32: Users can define what actions an agent is allowed to take for a category of email.
- FR33: Users can configure agents to categorize or tag email.
- FR34: Users can configure agents to draft replies.
- FR35: Users can configure agents to extract tasks.
- FR36: Users can configure agents to suggest calendar actions.
- FR37: Users can configure agents to create reminders.
- FR38: Users can configure agents to move email between sections or categories.
- FR39: Users can configure agents to prepare summaries.
- FR40: Users can configure agents to call approved external tools.

### Trust, Correction & Transparency

- FR41: Users can review and correct miscategorized email.
- FR42: Users can tell Ernest how similar email should be categorized in the future.
- FR43: Users can teach Ernest their preferences through corrective actions.
- FR44: Users can rely on Ask Ernest never sending email without explicit permission.
- FR45: Users can rely on Ask Ernest never fully deleting email without explicit permission.
- FR46: Users can review an audit log of AI actions, changes, and user-directed operations.
- FR47: Users can see what action was taken, when it occurred, and what agent, model, or rule was responsible.
- FR48: Users can understand and recover from AI mistakes without losing trust in the product.

### Integrations & Assistance Context

- FR49: Users can connect calendar integrations to Ask Ernest.
- FR50: Users can allow Ask Ernest to use calendar access for calendar-related assistance.
- FR51: Users can allow Ask Ernest to use contact information for contact-aware assistance.
- FR52: Users can use external tools approved by the product and enabled by the user.
- FR53: Users can use Notion or similar external knowledge tools if enabled in future supported integrations.

### Notifications & Cross-Platform Experience

- FR54: Users can receive local notifications for important email when importance can be determined on-device.
- FR55: Users can use Ask Ernest on iPhone.
- FR56: Users can use Ask Ernest on Mac.
- FR57: Users can experience continuity between mobile and desktop usage.
- FR58: Users can continue using core local capabilities when offline with previously available data.

### Access, Monetization & Limits

- FR59: Users can use a free tier of Ask Ernest with limited AI and agent capabilities.
- FR60: Users can access paid capabilities for more advanced triage, more agents, more tools, or stronger AI options.
- FR61: Users can use a limited number of agents and tools on the free tier.
- FR62: Users can upgrade when they want more complex workflow assistance.
- FR63: Users on the free tier can connect only one email account.

## Non-Functional Requirements

### Performance

- Newly available email should appear in Ask Ernest within **20 seconds** of reaching the user’s inbox under normal operating conditions.
- Once new email is available locally, categorization should complete within **2 to 3 seconds** under normal operating conditions.
- Performance must support a workflow where users can reach inbox clarity quickly without waiting on core triage behavior.

### Security

- All stored email data must remain encrypted at rest.
- Email data must only be decrypted at runtime within the client.
- External AI processing must never be enabled without explicit user opt-in.
- The system must minimize the risk of leaking personal information to unauthorized or malicious third parties.
- The product must help users identify potential scam or malicious emails.
- The system should defend against prompt injection attempts that could manipulate agent behavior or leak information.
- No email may be sent without the user’s express permission.

### Reliability

- The system must not leak personally identifiable or sensitive email information.
- The system must not transmit email information to malicious or unauthorized third parties.
- Email delivery into the client must remain timely enough that important messages are not surfaced too late to be useful.
- If categorization or AI assistance fails, the product should fail in a way that preserves user trust and recoverability rather than causing silent harmful behavior.

### Accessibility

- The product should provide strong general accessibility support for users with visual disabilities.
- The product should provide strong general accessibility support for users with hearing disabilities.
- Accessibility should be treated as a first-class product quality attribute across the iPhone and Mac experience rather than a later enhancement.

## Innovation & Novel Patterns

### Detected Innovation Areas

The primary innovation in Ask Ernest is the combination of **bounded user-defined agents**, **explicit trust controls**, and **complete auditability** inside an AI-native email client. The novel pattern is not simply “AI for email,” but a model where users can delegate meaningful inbox work to AI while retaining clear permission boundaries, visibility, and control.

This challenges a common assumption in the market: that AI is inherently untrustworthy, opaque, or too unbounded for everyday users to manage safely. Ask Ernest’s thesis is that AI can be made trustworthy enough for average users if it is constrained, transparent, correctable, and easy to understand.

### Market Context & Competitive Landscape

Competing AI-assisted email clients validate demand for inbox automation, prioritization, and drafting. Ask Ernest’s innovation is not the use of AI itself, but the attempt to tame AI into a user-governed assistant model. This creates differentiation through bounded delegation rather than unconstrained automation.

The most important competitive contrast is that Ask Ernest treats trust, auditability, and agent control as product primitives rather than back-office details.

### Validation Approach

This innovation should be validated through usage behavior rather than stated preference alone. A strong signal is sustained product use by users who actively engage with high-priority Email GPS categories such as Your Name / For You and To Respond, then optionally return later to lower-priority buckets such as Review, Receipts / Financials, or Newsletters. That would indicate the system is successfully reshaping user attention and trust.

Validation should also look for signs that users repeatedly rely on Ernest’s categorization and workflow structure rather than treating it as a one-time novelty.

### Risk Mitigation

The core innovation risk is that bounded agents still feel unsafe, confusing, or insufficiently trustworthy. If users do not trust the agentic model, the product thesis weakens directly because bounded assistant behavior is central to the product, not a side feature.

The strategic fallback is not to dilute the product into a simpler non-agentic client, but to accept that users who do not trust this model may choose not to use Ask Ernest. That means the product must invest heavily in trust-building design, correction flows, permission clarity, and transparent auditability from the start.
