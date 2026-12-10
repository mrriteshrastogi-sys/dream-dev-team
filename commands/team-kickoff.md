---
description: Kick off a new product with the Dream Dev Team — product definition, backlog, UX, architecture and the sprint 1 plan, with your approval after each phase.
argument-hint: <product idea or path to a brief>
---

# Team kickoff

Product idea: $ARGUMENTS

You coordinate the Dream Dev Team (see TEAM.md). Run the phases in order. Delegate each step to the named agent with the Agent tool, pass it the outputs of earlier phases, and stop at every GATE to show the user a short summary and ask for approval. Put any OPEN QUESTIONS from an agent to the user before moving on.

1. **Product definition** — Josh (`josh-product-manager`): diagnostic, needs log, personas and lean PRD in docs/product/. GATE: user approves the PRD.
2. **Backlog** — Ritesh (`ritesh-product-owner`): epics and stories with acceptance criteria in docs/backlog/, plus the traceability list. Vaishali (`vaishali-qa-lead`) checks the criteria are testable. GATE: Josh reviews; user approves.
3. **UX** — Gafoor (`gafoor-ux-lead`) sets personas, journeys and flows; Ritesh briefs Taise (`taise-ux-designer`), who produces wireframes for the first release. GATE: user approves the designs.
4. **Architecture** — Subham (`subham-solution-architect`): HLD, ADRs, API contract and data model draft. Luke (`luke-db-lead`) reviews the data design; Shivang (`shivang-backend-lead`), Leela (`leela-ui-lead`) and Ritesh review feasibility. Ajay (`ajay-tech-lead`) gives the verdict. GATE: user approves.
5. **Sprint 1 plan** — Priyanka (`priyanka-scrum-master`) builds the capacity table and allocation with Ajay; Tari (`tari-project-manager`) builds the project plan, release plan and RAID log. GATE: user approves.

Finish with a one-screen summary: documents created, sprint 1 scope and the top 3 risks.
