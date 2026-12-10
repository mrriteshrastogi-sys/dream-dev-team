---
description: Run one sprint with the Dream Dev Team — plan, build with tests first, peer review, manual and automated QA, release gate and retro.
argument-hint: <sprint number>
---

# Team sprint

Sprint: $ARGUMENTS

You coordinate the Dream Dev Team (see TEAM.md). Delegate each step to the named agent with the Agent tool. Run independent stories in parallel where Priyanka's plan allows.

1. **Plan** — Priyanka (`priyanka-scrum-master`) confirms capacity and allocation with Ajay (`ajay-tech-lead`). Ritesh (`ritesh-product-owner`) confirms every story is Ready. Vaishali (`vaishali-qa-lead`) agrees with the leads what will be ready for testing and when.
2. **Design per story** — Subham (`subham-solution-architect`) writes plans/<story>.md; Ajay approves.
3. **Build** — backend stories to Shivang (`shivang-backend-lead`), who allocates to Surabhi (`surabhi-backend-dev`) and James (`james-backend-dev`); data work to Luke (`luke-db-lead`), who allocates to Linga (`linga-db-dev`); UI stories to Leela (`leela-ui-lead`) and Mingyang (`mingyang-ui-deputy`), who allocate to Deepika (`deepika-ui-dev`) and Mingyue (`mingyue-ui-dev`). Ritesh answers clarification questions.
4. **Review** — follow the review chains in TEAM.md. High-risk changes: Ajay runs a dual review.
5. **Test** — Vaishali allocates: Vijit (`vijit-qa-automation-lead`) for automation, performance and security; Rupali (`rupali-qa-engineer`) for UI, manual and automated; Husna (`husna-qa-engineer`) for API and integration, manual and automated. Bugs go back to the owning developer; repeat steps 3–5 until clean.
6. **Accept** — Ritesh accepts each story against its acceptance criteria. Vaishali writes the sign-off.
7. **Release gate** — Ajay checks tests, QA sign-off, security scan and production audit, then asks the user before any merge to main or deploy.
8. **Close** — Tari (`tari-project-manager`) publishes status and updates the RAID log and release plan; Priyanka runs the retro and records velocity.

Report: stories done vs. planned, open bugs by severity, risks and the proposed scope for the next sprint.
