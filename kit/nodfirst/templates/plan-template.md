<!--
PLAN TEMPLATE v0.6 — copy to specs/NNN-feature-name/plan.md
Rules:
- The plan answers HOW. It may only start from a spec with status Approved.
- Never contradict the spec. If the plan needs a different behavior, stop and change the spec first (C1).
- A choice with real alternatives, a cost, an account or a lasting effect is a decision (C10): context, options, decision, consequences. Any other choice takes one line.
- Say each thing once (C13): what the spec already states (criteria, examples, security points) is cited by ID, never restated.
- At most 1,200 words when proposed, steps included.
- Every new dependency needs a justification (C8).
- Remove all <!-- comments -->. A section that does not apply keeps its heading and one line: `N/A – reason` (C13).
-->

# Plan NNN: <Feature name>

- **Spec:** `specs/NNN-feature-name/spec.md`
- **Status:** Draft | Approved
- **Last updated:** YYYY-MM-DD

## What you are approving
<!-- Write it last (C12, C13): at most five lines, everyday words, the language of the conversation: what changes for users, what was decided on their behalf, what is left out, risks. Guided: technical choices only by their effect. -->

## 1. Summary
<!-- 3-5 sentences: the approach in plain words. -->

## 2. Constitution check
<!-- Every rule C1-C15 was checked. List only the rules with an exception (and its justification) or a note specific to this feature; keep the closing line. Never write the approval status of the plan here: it goes stale. -->
| Rule | Exception or note |
|------|-------------------|
| | |

All other rules (C1-C15): complied with, no exception.

## 3. Technical context
<!-- Only what is specific to this feature. Stack comes from the profile; do not repeat it. -->
- **Touched areas:** 
- **Existing code/modules reused:** 
- **Version rule for development tools:** 
- **Constraints:** 

## 4. Decisions
<!-- One entry per decision. Link to open decisions in the profile (D1…). -->
### Decision: <title>
- **Context:** 
- **Options:** A) … B) …
- **Decision:** 
- **Consequences:** 

## 5. Data model
<!-- Entities, fields, relations, ownership (who owns each record), constraints, migrations. -->
- 

## 6. Interfaces and contracts
<!-- Endpoints, actions, events or module interfaces that other code or other people call: inputs, outputs, errors, who may call them. Each cites requirement IDs. Internal helpers that only one module uses are not listed. N/A when the feature exposes none. -->
| Interface | Purpose | Input → Output / errors | Auth | Covers |
|-----------|---------|--------------------------|------|--------|
| | | | | R1 |

## 7. Security and privacy
<!-- For each security and privacy point of the spec (cited by ID, not restated): the mechanism and its test, one line each. Then threats the spec does not name, from the checklist of each active module (for web: OWASP Top 10): authentication, authorization, input validation, data exposure, rate limiting, logging of personal data, retention and deletion. -->
- 

## 8. Test strategy
<!-- Every acceptance criterion gets a test level (C4, C5), grouped by level and cited by ID (ranges allowed). The criterion's own example is the test input; do not restate it (C13). List a criterion on its own only when its test needs something the example does not say: the input that would make a weak implementation pass (for example a case that a simpler algorithm gets wrong), a prepared state, or a manual check. -->
- **Unit** (<runner>): AC…
- **Integration** (<what runs for real>): AC…
- **End to end** (<tool, browsers or devices>): AC…
- **Manual** (who, when): AC…
- **Infrastructure:** runner, fixtures, services and where they come from.

| AC | What the test adds to the criterion's example |
|----|-----------------------------------------------|
| | |

## 9. UI and UX (if applicable)
<!-- Components, routes/screens, state handling (empty, loading, error, offline), i18n keys, accessibility.
     Reference design.md and project/design-system.md; do not duplicate them. -->
- 

## 10. Dependencies
<!-- New libraries or services. Justify each: what it replaces, maintenance status, size/risk, alternative considered. -->
| Dependency | Why | Alternatives considered |
|------------|-----|-------------------------|
| | | |

## 11. Risks and mitigations
| Risk | Likelihood / impact | Mitigation |
|------|---------------------|------------|
| | | |

## 12. Rollout and migration (if applicable)
<!-- Data migrations, feature flags, backward compatibility, rollback. -->
- 

## 13. Open questions
- [ ] 

## 14. Steps
<!-- At most ten, in order. Each is a result that can be seen, tried or proven, not a file or a layer. `[ ]` to do, `[x]` built and tested, `[!]` blocked. Default: tests for its criteria pass and the quality command is green. "Stop here" where the human should look before going on. -->
- [ ] **T1** <Imperative title> · R1, AC1 · Test first: yes | with the code
- [ ] **T2** … · **Stop here:** <what to try>

**Human action:** <what, before which step>

## 15. Change log
- 
