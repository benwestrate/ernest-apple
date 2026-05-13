---
title: "Product Brief Distillate: ios"
type: llm-distillate
source: "product-brief-ios.md"
created: "2026-04-30T00:20:00Z"
purpose: "Token-efficient context for downstream PRD creation"
---

# Product Brief Distillate: Ask Ernest

## Product Core
- Ask Ernest is a **consumer, Apple-first, AI-native email client** focused on **iPhone and Mac at launch**; iPad comes later.
- Product promise: **"Your private AI executive assistant for email."**
- Stronger positioning line from user: **"It’s like getting an executive assistant without having to train them."**
- Emotional outcomes are **relief** and **trust**.
- Core experience goal: user opens the app and **instantly sees what matters** and feels email has become useful rather than overwhelming.

## Primary Users
- Primary launch wedge: **busy professionals**.
- Additional relevant user groups mentioned: **executives, founders, and individuals managing a household**.
- Best-first-customer choice was narrowed to busy professionals even though broader use cases exist.

## Problem Context
- Main pain points:
  - too much email volume
  - important email getting lost
  - slow path to identifying what matters
  - friction in formulating answers quickly
- User wants the app to act like an **executive assistant**, specifically inspired by **Dan Martell’s Email GPS** concept/reference.
- “What matters” includes all of the following simultaneously:
  - urgent messages from important people
  - emails blocking decisions or action
  - time-sensitive follow-ups
  - financial/household/admin tasks
  - opportunities and high-value conversations

## UX / Product Experience Signals
- Opening view should be a **Today / Waiting On / Needs Reply / FYI** dashboard.
- Desired product feel is a blend of:
  - **Things** → calm, structured, action-oriented clarity
  - **1Password** → trust, privacy, security
  - **Apple Mail** → familiarity and dependable native foundations
- Product should be a **full email client**, not just a triage layer or companion app.
- Default experience should lean toward **one unified cross-account view** rather than separate inboxes.

## Platform and Account Scope
- Launch platforms: **iPhone and Mac**.
- Explicitly out of v1: **iPad app**.
- Multi-account support is required at first launch.
- Initial provider support should include:
  - **Gmail**
  - **Outlook**
  - **IMAP**

## MVP / v1 Functional Scope Signals
- Must-have v1 assistant behaviors:
  - inbox prioritization
  - remind/follow-up suggestions
  - task extraction
  - auto-triage into categories
- Product should also support **replying within the app** because it is a full email client.
- AI-assisted reply drafting is in scope.
- Suggested calendar actions are in scope.
- Calendar integrations are in scope.
- Explicitly out of v1: **calendar views**.

## Agent System Requirements Hints
- Important differentiator: users should be able to create **agents for specific categories of email**.
- User wants **both**:
  - recommended templates users can customize
  - fully custom agents users define from scratch
- Example category behaviors mentioned:
  - if an email has a **calendar invite**, an agent should take actions the user has defined for calendar-related handling
  - if it is a **meeting follow-up**, the user should be able to specify what the agent can/should do for that type of email
- v1 agent actions in scope:
  - categorize/tag emails
  - draft replies
  - extract tasks
  - suggest calendar actions
  - create reminders
  - move emails between sections
  - prepare summaries
  - call external tools

## Tool / Integration Signals
- First external tool category clearly in scope: **calendars**.
- Possible early additional integration: **Notion**.
- Other external tools remain undecided.

## Privacy, Security, and AI Policy Constraints
- Privacy model chosen: **zero-knowledge for stored data only**.
- Remote AI is allowed via **encrypted/redacted intermediates**.
- Remote AI policy is not just technical; it is user-controlled product behavior.
- User specified desired AI processing defaults:
  - **Local Only**
  - **Ask Every Time**
  - **Remote Allowed**
- Hard safety boundary: app should **never agentically send email** without explicit user permission.
- Hard safety boundary: app should **never fully delete email** without explicit user permission.
- These “never do without permission” rules are central to trust and should likely become explicit PRD principles and possibly non-negotiable acceptance criteria.

## Business Model and Monetization Signals
- Business model instinct: **free + paid subscription**.
- Free tier should likely include:
  - local AI triage
  - maybe **one agent**
  - maybe **one tool**
- Paid upgrade should be justified by:
  - more complex / nuanced triage
  - more tools
  - more agents
  - possibly stronger remote-model capabilities
- Remote AI may be a **paywalled option** and/or a **user-selectable usage mode**; monetization model here is not fully decided.

## Competitive Context
- Named competitors/substitutes:
  - **Superhuman**
  - **Shortwave**
  - user also implied “among others” without detailing full landscape
- User’s preferred differentiation sentence: **private, AI native, and Apple first**.
- Stronger practical differentiator versus Apple Mail + manual habits: **“It’s like getting an EA without having to train them.”**
- Research snapshot captured during briefing:
  - Shortwave appears strong on AI automation, filters, drafting, scheduling, search, and integrations like calendar and Notion.
  - This suggests Ask Ernest should not position merely as “AI for email,” but as a **trusted, bounded, Apple-native assistant**.

## Success Signals
- User-defined real-world success metric: **“My wife (Ann) likes it and it makes her job easier.”**
- This should be interpreted as a proxy for:
  - immediate usefulness
  - low-friction onboarding
  - dependable prioritization
  - meaningful day-to-day time savings
  - trust sufficient for habitual use

## Go-to-Market Signals
- Early acquisition instinct: **social media and other forms of advertising**.
- GTM specifics are still light and should be expanded in PRD or subsequent strategy artifacts.

## Vision / Longer-Term Direction
- Long-term ambition: Ask Ernest could become **a personal assistant (read: agent) for more than just email**.
- Email is the wedge, not necessarily the final category.
- Future product could become a broader trusted personal assistant layer across communication and action workflows.

## Rejected / Deferred / Out-of-Scope Ideas
- **iPad at launch** was discussed, then explicitly moved out of v1.
- **Calendar views** explicitly out of v1, even though calendar-related suggestions/integrations are in scope.
- No commitment yet to broad non-calendar tool ecosystem beyond a possible Notion integration.
- No commitment yet to fully autonomous sending/deleting behaviors; in fact, explicit rejection of those without permission.

## Open Questions for PRD
- How exactly should the **Today / Waiting On / Needs Reply / FYI** classification logic work?
- What data can be safely **redacted** while still preserving enough context for remote AI usefulness?
- What is the exact user experience for switching among **Local Only / Ask Every Time / Remote Allowed**?
- What specific actions can agents take automatically vs only suggest for approval?
- How should the app explain **why** an email is surfaced as important to increase user trust?
- What is the minimal onboarding needed so the product feels like an assistant “without training,” while still allowing personalization?
- What is the best premium boundary: remote models, more agents, more integrations, or higher-complexity workflows?
- What should the first calendar integration surface actually do if calendar views are out of scope?
- What specific social/paid acquisition messaging should lead with privacy vs speed vs assistant metaphor?

## Source / Process Notes
- No local planning artifacts or project docs were found during contextual discovery; this distillate is primarily based on direct user elicitation.
- User explicitly requested that follow-up questions be asked **one at a time** during discovery.
