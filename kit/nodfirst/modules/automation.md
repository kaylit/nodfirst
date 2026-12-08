# Module: Automations and integrations

> **⚠ PARTLY PROVEN.** Used once, on a sketch: an n8n workflow file (AU7) imported into the owner's own n8n and worked once the owner linked their credentials (2026-12-08). The other rules come from current guidance (sources at the end, verified on 2026-12-03); `init` asks the human to confirm before using this module.

**Version:** 0.2
**Scope:** work that connects existing services: workflows started by a schedule or an event, webhooks, sync between apps, scripts. Built as code or in an automation tool (n8n, Make, Zapier or similar; the tool is chosen in the plan after research). If the project also runs a service of its own, activate `backend`; if a step calls a generative model, `ai`.
**State:** partly proven (AU7 with n8n, once).

## Rules (in addition to the constitution)

- **AU1 – Failures are never silent.** Every step says what happens when it fails: how many retries, then who is told and how. An error path that notifies a named person is part of the feature.
- **AU2 – Running twice is safe.** Events may arrive more than once. Each run identifies its event (the provider's event ID or a key built from the data) and skips one already handled; running again gives the same result, with no double email, payment or record.
- **AU3 – Incoming webhooks are verified (C6).** Signature and timestamp are checked on the raw body before anything else; an unsigned or invalid request is rejected and does nothing.
- **AU4 – No credentials in files.** Credentials live in the tool's credential store or a secret manager. Generated or exported files carry none (check names and headers too). Creating the connections to the human's accounts is a **Requires human action** step.
- **AU5 – External services change.** For each service the plan records its limits (rate, quotas, size), paging, time-outs and errors, from its current documentation with the date; the spec says what happens when a field is missing, empty or new.
- **AU6 – Least access.** Each connection gets the minimum permissions. Which data passes through which service, and in which region, goes in `project/business.md`.
- **AU7 – Delivering a workflow for an automation tool.** When the plan chooses a tool, the deliverable is: the **file the tool imports** (for example an n8n workflow in JSON or a Make blueprint), valid for that tool and version, not only valid JSON. **Before writing or changing it, check the current official documentation** for the version the human runs (cloud or self-hosted, version number asked or read from the instance): node or module names and their type versions, parameters, available integrations and the import format; never from memory. When the human can export a small workflow from their own instance, use it as the reference for the format. Record what was checked, with the date, in the task note; a **setup guide** (connections to create, settings, how to switch it on and off); and the **test cases**. The import is proven on a test copy before the task is done; when the agent cannot do it, it is a Requires human action step with exact instructions.
- **AU8 – Testing.** Logic written as code (mapping, rules, transformations) has unit tests. A workflow in a tool is tested on a **test copy with test accounts**, never on the live one, with fixed input data for at least: the normal case, a missing field, a duplicate event, a failing external service, an empty result. The error path is tested in a run that behaves like a live one (some tools start error handlers only for active workflows). Fixed sample data is refreshed when a service's responses change. What the agent cannot run goes to "Needs a human" with steps.
- **AU9 – A test switch for actions with effects.** Sending, charging, deleting and publishing have a switch that records the action instead of doing it, used in tests.
- **AU10 – Every run leaves a trace** the human can read: time, event, result; no personal data beyond what is needed.

## Typical quality gates (copy into `project/profile.md`, Section 6)
1. Unit tests of the logic written as code, 2. every test case run on the test copy, error path included, 3. the generated file imports into the chosen tool's version, 4. no credentials in the repository or in generated files, 5. the gates of the other active modules.

## Checklists

**Specify.** Triggers (schedule, event, manual), every service involved and what is read or changed in each; the duplicate rule (AU2); for each failure, who is told; the data that passes through each service (AU6).

**Plan.** Research now, with sources and dates: whether an existing tool or code fits better (cost per run, limits of the free plan, where it runs, how data leaves if the human changes tool); the chosen tool's current import format, nodes or modules and integrations, and the version the human runs; each service's limits (AU5). The test copy and test accounts, and who creates them.

**Tasks.** Every task that writes or changes the import file repeats the documentation check of AU7 for the version in use. Order: test copy and test accounts (human action), the tool's version (human action if the agent cannot read it), the duplicate and error paths first, then each step with its test cases, then the import file and setup guide, then a full run on the test copy.

## Typical open decisions
Code or tool (and which), where it runs, who is told of failures, test accounts, how often it runs and its cost.

## Sources (verified on 2026-12-03; check for newer versions in the plan)
n8n documentation: export and import of workflows (JSON; credentials re-linked after import), data pinning (manual testing only). Make help: scenario blueprints (connections recreated after import). Webhook practice: verify signatures on the raw body, deduplicate by event ID, assume each event can arrive twice.

## Proven and not yet proven
- **Proven once:** AU7 with n8n (a sketch of 14 steps: form, alert, daily summary, failure notice; imported and working, credentials linked by the owner, 2026-12-08); AU4 (no credentials in the file) held.
- **Not yet proven:** the other rules; AU7 for Make and other tools; AU8 test cases run on a test copy and reported.
