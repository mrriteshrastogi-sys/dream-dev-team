# Configuration

There are two parts: this GitHub repository, and Claude Code in the projects where you use the team.

## 1. This repository

### Apply with the script

`scripts/setup-repo.sh` (needs the GitHub CLI, logged in with admin rights) applies:

| Setting | Value |
|---|---|
| Features | Issues on; wiki, projects and discussions off |
| Merging | Squash merge only; head branches deleted after merge |
| Description and topics | Set (`claude-code`, `ai-agents`, `subagents`, `multi-agent`, `agile`, `scrum`, `sdlc`) |
| Labels | `epic`, `story`, `bug`, `backend`, `database`, `ui`, `qa`, `agent`, `blocked`, `high-risk` |
| Ruleset "Protect main" | Pull request required (0 approvals, so a solo owner can merge), no force push or deletion, linear history, conversations resolved, the `validate` check must pass |

Rulesets on private repositories need GitHub Pro, Team or Enterprise. On GitHub Free the script reports this and carries on.

### Set in the web UI

- **Settings → Code security:** turn on Dependabot alerts, and secret scanning with push protection if your plan offers it.
- **Settings → Actions → General:** allow GitHub Actions (needed for the validation workflow).
- **About (gear icon on the repo page):** untick Releases, Packages and Deployments if you don't need them.

### What is already in the repo

- `.github/workflows/validate-agents.yml` runs `scripts/validate_agents.py` on every pull request and push to `main`. It checks agent frontmatter, unique names, models, that every skill and command exists in the skills repo, that TEAM.md lists every agent, and that no private notes are committed.
- `.github/ISSUE_TEMPLATE/` has Story (with acceptance criteria and Definition of Ready), Bug and Epic forms.
- `.github/pull_request_template.md` has a short checklist.
- `.gitignore` keeps private notes, `.env` files, `.mcp.json` and local settings out.

Run the validator locally before you push:

    pip install pyyaml
    git clone --depth 1 https://github.com/affaan-m/ECC /tmp/skills-source
    python scripts/validate_agents.py --skills-root /tmp/skills-source

## 2. Claude Code in your projects

### Install

    scripts/install.sh project /path/to/your/project   # team + guardrails + CLAUDE.md for one project
    scripts/install.sh user                            # team for every project (~/.claude)

The installer never overwrites existing files.

### Guardrails: `.claude/settings.json`

The template in `templates/project/.claude/settings.json`:

- **Allows** tests, builds, lint and local git work (status, diff, branch, add, commit).
- **Asks first** for `git push`, opening or merging PRs, Docker, Kubernetes, Terraform and publishing.
- **Denies** force pushes, pushing to `main`, `git reset --hard`, `rm -rf`, and reading `.env` or secrets.

Adjust the test commands to your stack. Personal overrides go in `.claude/settings.local.json`, which is git-ignored.

### Project brief: `CLAUDE.md`

`templates/project/CLAUDE.md` tells the main session who does what, where documents live, and the delivery rules. Fill in the TODOs (product, stack, run and test commands, environments).

### Connectors (MCP)

`templates/project/.mcp.json.example` lists three servers the team uses:

| Server | Used by |
|---|---|
| GitHub | PRs, issues, reviews (or install the `gh` CLI instead) |
| Atlassian (Jira) | Ritesh's backlog sync, Tari's status, `/jira` |
| Figma | Taise's Figma frames and FigJam flows |

Copy it to `.mcp.json` only in projects where you want them, keep tokens in environment variables (for example `GITHUB_TOKEN`), and check each provider's documentation for the current server URL. `.mcp.json` is git-ignored here; add it to each project's `.gitignore` too.

### Models and cost

Leads, Subham, Mingyang and Vijit use `opus`; everyone else uses `sonnet`. To cut cost, move Mingyang, Vijit and Subham to `sonnet` first. Change the `model:` line in the agent file.
