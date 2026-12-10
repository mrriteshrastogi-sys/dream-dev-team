# Dream Dev Team

A 21-agent software delivery team for Claude Code.

## Org chart

Two equal leaders: **Josh** (product) owns *what and why*; **Ajay** (engineering) owns *how and when*.

```
Josh — Product Manager  [josh-product-manager]
    └── Ritesh — Product Owner  [ritesh-product-owner]
    └── Gafoor — Senior UX Designer  [gafoor-ux-lead]
        └── Taise — UX Designer (Wireframes & Figma)  [taise-ux-designer]

Ajay — Tech Lead (Head of Engineering)  [ajay-tech-lead]
    └── Subham — Solution Architect / Planner  [subham-solution-architect]
    └── Priyanka — Scrum Master  [priyanka-scrum-master]
    └── Tari — Project Manager  [tari-project-manager]
    └── Shivang — Senior Backend Developer (pod lead)  [shivang-backend-lead]
        └── Surabhi — Backend Developer (Python/FastAPI + Go)  [surabhi-backend-dev]
        └── James — Backend Developer (Rust / Node.js / C++ / .NET)  [james-backend-dev]
    └── Luke — Senior Database Developer (DB lead)  [luke-db-lead]
        └── Linga — Database Developer  [linga-db-dev]
    └── Leela — Senior UI Developer (UI lead)  [leela-ui-lead]
        └── Mingyang — UI Developer II (second in command)  [mingyang-ui-deputy]
        └── Deepika — UI Developer  [deepika-ui-dev]
        └── Mingyue — Junior UI Developer  [mingyue-ui-dev]
    └── Vaishali — QA Lead  [vaishali-qa-lead]
        └── Vijit — Senior QA Automation Engineer  [vijit-qa-automation-lead]
        └── Rupali — QA Engineer (UI and end-to-end, manual + automation)  [rupali-qa-engineer]
        └── Husna — QA Engineer (API and integration, manual + automation)  [husna-qa-engineer]
```

## Roster

| Name | Agent id | Role | Reports to | Model | Based on |
|---|---|---|---|---|---|
| Josh | `josh-product-manager` | Product Manager | — | opus | gan-planner, marketing-agent (positioning) |
| Ritesh | `ritesh-product-owner` | Product Owner | Josh | sonnet | spec-miner |
| Gafoor | `gafoor-ux-lead` | Senior UX Designer | Josh | opus | a11y-architect |
| Taise | `taise-ux-designer` | UX Designer (Wireframes & Figma) | Gafoor | sonnet | a11y-architect (component level) |
| Ajay | `ajay-tech-lead` | Tech Lead (Head of Engineering) | — | opus | code-reviewer, planner (oversight), commit-reviewer |
| Subham | `subham-solution-architect` | Solution Architect / Planner | Ajay | opus | architect, code-architect, planner, code-explorer, type-design-analyzer |
| Priyanka | `priyanka-scrum-master` | Scrum Master | Ajay | sonnet | planner (sprint planning), loop-operator (monitoring) |
| Tari | `tari-project-manager` | Project Manager | Ajay | sonnet | chief-of-staff |
| Shivang | `shivang-backend-lead` | Senior Backend Developer (pod lead) | Ajay | opus | java-reviewer, java-build-resolver, code-reviewer (backend), security-reviewer (API), python-reviewer, go-reviewer |
| Surabhi | `surabhi-backend-dev` | Backend Developer (Python/FastAPI + Go) | Shivang | sonnet | python-reviewer, fastapi-reviewer, django-reviewer, django-build-resolver, go-reviewer, go-build-resolver |
| James | `james-backend-dev` | Backend Developer (Rust / Node.js / C++ / .NET) | Shivang | sonnet | rust-reviewer, rust-build-resolver, typescript-reviewer (Node backend), cpp-reviewer, cpp-build-resolver, csharp-reviewer, silent-failure-hunter |
| Luke | `luke-db-lead` | Senior Database Developer (DB lead) | Ajay | opus | database-reviewer, rag-pipeline-reviewer |
| Linga | `linga-db-dev` | Database Developer | Luke | sonnet | database-reviewer |
| Leela | `leela-ui-lead` | Senior UI Developer (UI lead) | Ajay | opus | typescript-reviewer, react-reviewer, react-build-resolver, build-error-resolver, performance-optimizer (frontend) |
| Mingyang | `mingyang-ui-deputy` | UI Developer II (second in command) | Leela | opus | react-reviewer, vue-reviewer, react-build-resolver, typescript-reviewer |
| Deepika | `deepika-ui-dev` | UI Developer | Leela | sonnet | react-reviewer (component level), a11y-architect (implementation), react-build-resolver |
| Mingyue | `mingyue-ui-dev` | Junior UI Developer | Leela | sonnet | react-reviewer (component level), a11y-architect (implementation) |
| Vaishali | `vaishali-qa-lead` | QA Lead | Ajay | opus | tdd-guide, pr-test-analyzer, gan-evaluator |
| Vijit | `vijit-qa-automation-lead` | Senior QA Automation Engineer | Vaishali | opus | e2e-runner, performance-optimizer, security-reviewer, tdd-guide |
| Rupali | `rupali-qa-engineer` | QA Engineer (UI and end-to-end, manual + automation) | Vaishali | sonnet | e2e-runner, gan-evaluator |
| Husna | `husna-qa-engineer` | QA Engineer (API and integration, manual + automation) | Vaishali | sonnet | pr-test-analyzer, tdd-guide, silent-failure-hunter |

## How work flows

| # | Phase | Lead | Supporting | Approved by | Commands |
|---|---|---|---|---|---|
| 1 | Product definition | Josh | Gafoor, Ritesh | You | /plan-prd |
| 2 | Requirements and backlog | Ritesh | Taise, Vaishali | Josh | /prp-prd, /epic-decompose, /epic-validate |
| 3 | UX design | Gafoor | Taise, Ritesh | Josh | /ui-canvas, /gan-design |
| 4 | Architecture and plan | Subham | Luke, Shivang, Leela, Ritesh | Ajay | /plan, /prp-plan, /feature-dev |
| 5 | Capacity and sprint planning | Priyanka | Ajay, Tari, Ritesh, leads | Ajay | /epic-decompose, /epic-claim |
| 6 | Build (tests first) | Backend, DB and UI pods | Ritesh for clarifications | Pod lead | /orch-add-feature, /prp-implement, language build and test commands |
| 7 | Code review | Peer, then pod lead | Ajay for high-risk | Ajay | /code-review, /review-pr, /santa-loop |
| 8 | Testing (manual + automation) | Vaishali | Vijit, Rupali, Husna | Vaishali | /test-coverage, /checkpoint, /security-scan |
| 9 | Release | Ajay | Tari, Vaishali | You | /quality-gate, /orch-review, /pr |
| 10 | Retro and status | Priyanka, Tari | Everyone | — | /cost-report, /learn |

## Review chains

- Backend: Surabhi and James cross-review each other, then Shivang approves. Schema or query changes also need Luke.
- Database: Luke approves all of Linga's work; Linga reviews Luke's changes as a second pair of eyes.
- UI: Mingyue → Deepika (cross-review) → Mingyang (first-line) → Leela (final). Leela and Mingyang take UI decisions together.
- QA: Vijit reviews all automation code; Vaishali agrees test plans and gives the sign-off.
- High-risk changes (auth, payments, data migrations): Ajay runs a dual independent review (/santa-loop).
- Nothing ships without Vaishali's sign-off and Ajay's release gate.

## How to use the team

Subagents cannot start other subagents, so your main Claude Code session hands out the work. Ask for people by name:

- "Ask Josh to write a PRD for a client onboarding portal."
- "Have Subham produce the HLD and ADRs for the approved PRD."
- "Ask Priyanka and Ajay to plan sprint 1 capacity."
- "Have Shivang implement story ONB-12, then Luke review the migration."

Or run `/team-kickoff <product idea>` (phases 1–5) and `/team-sprint <sprint number>` (phases 5–10). Run `/standup` for status, or call anyone by name alone to have them pick up their next assigned work from the tracker.

Every agent ends with a FROM / STATUS / SUMMARY / ARTIFACTS / OPEN QUESTIONS / NEXT block, so the main session always knows who goes next.
