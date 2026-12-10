# Dream Dev Team

21 Claude Code agents organised as a software delivery team: product, UX, architecture, delivery, backend, database, UI and QA. See [TEAM.md](TEAM.md) for the org chart, roster, workflow and review chains.

| Pod | People |
|---|---|
| Product | Josh (product manager), Ritesh (product owner) |
| UX | Gafoor (lead), Taise |
| Engineering leadership | Ajay (tech lead), Subham (architect), Priyanka (scrum master), Tari (project manager) |
| Backend | Shivang (lead), Surabhi, James |
| Database | Luke (lead), Linga |
| UI | Leela (lead), Mingyang, Deepika, Mingyue |
| QA | Vaishali (lead), Vijit, Rupali, Husna |

## Requirements

- Claude Code.
- The skills and slash commands from Everything Claude Code (github.com/affaan-m/ECC). Install them first by following its README.

## Install

    git clone https://github.com/mrriteshrastogi-sys/dream-dev-team.git
    cd dream-dev-team
    scripts/install.sh project /path/to/your/project   # or: scripts/install.sh user

Then open the project in Claude Code, run `/agents` to check the team is listed, and start with:

    /team-kickoff <your product idea>
    /team-sprint 1

## Repository layout

```
agents/                 21 agent definitions
commands/               /team-kickoff, /team-sprint and /standup
TEAM.md                 org chart, roster, workflow, review chains
templates/project/      CLAUDE.md, .claude/settings.json and .mcp.json.example for your projects
scripts/install.sh      install into a project or ~/.claude
scripts/setup-repo.sh   apply recommended GitHub settings, labels and branch ruleset
scripts/validate_agents.py   checks run in CI on every pull request
docs/configuration.md   repository and Claude Code configuration guide
.github/                CI workflow, issue templates, PR template
```

## Notes

- If the skills were installed as a plugin, their names may carry a prefix (for example `ecc:postgres-patterns`). If an agent reports a missing skill, add that prefix under `skills:` in its file.
- Change any agent's `model:` line to suit your budget (see docs/configuration.md).
- Changes go through pull requests; the validation workflow must pass before merging.
