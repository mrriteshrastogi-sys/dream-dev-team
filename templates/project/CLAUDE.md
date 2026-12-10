# Project instructions

## Team

This project is built with the Dream Dev Team (see `.claude/TEAM.md`). The main session coordinates; hand work to team members by name:

- Product and priorities: Josh. Requirements and acceptance criteria: Ritesh.
- UX: Gafoor (direction, design system), Taise (wireframes, Figma).
- Architecture and implementation plans: Subham. Engineering decisions and release gate: Ajay.
- Sprint capacity and tracking: Priyanka. Project plan, releases and risks: Tari.
- Backend: Shivang (lead), Surabhi, James. Database: Luke (lead), Linga.
- UI: Leela (lead), Mingyang, Deepika, Mingyue. QA: Vaishali (lead), Vijit, Rupali, Husna.

Start a new product with `/team-kickoff <idea>`, then run each sprint with `/team-sprint <n>`. Run `/standup` for everyone's done, next and blockers.

### Calling a team member by name

When the user's message is just a team member's name, or a name with a short go-ahead ("Shivang", "Luke, go", "Surabhi, take the next one"), hand off to that agent with the Agent tool, using their agent id from `.claude/TEAM.md`, and the task: "Pick up your next assigned work from the sprint tracker." Don't ask the user what the task is first.

## Project

- Product: TODO (one line on what this project is and who it is for)
- Tech stack: TODO (for example: Java 21 + Spring Boot, PostgreSQL, React + TypeScript + Vite)
- Run locally: TODO
- Test commands: TODO (backend, frontend, end-to-end)
- Environments: TODO

## Where things live

- `docs/product/` — PRDs, personas, needs log, roadmap (Josh)
- `docs/backlog/` — epics, stories, traceability (Ritesh)
- `docs/ux/` and `design/` — journeys, design system, wireframes (Gafoor, Taise)
- `docs/architecture/`, `docs/adr/`, `contracts/`, `plans/` — design, decisions, API contracts, story plans (Subham)
- `docs/data/`, `migrations/` — data model and migrations (Luke, Linga)
- `docs/delivery/` — sprint plans, trackers, RAID log, status (Priyanka, Tari)
- `docs/qa/`, `tests/` — test strategy, plans, sign-offs and automation (Vaishali's team)

## Rules

- Work on feature branches; open a pull request for every change. Never push to `main` directly.
- Tests first. A change without tests is not done.
- Never merge or deploy without Vaishali's QA sign-off, Ajay's release gate and the user's go-ahead.
- Never put secrets in the repo. Use environment variables.
