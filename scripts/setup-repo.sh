#!/usr/bin/env bash
# Apply the recommended GitHub settings to this repository.
# Needs the GitHub CLI (gh), logged in with admin rights on the repo.
# Safe to run more than once.
set -euo pipefail

REPO="${1:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}"
echo "Configuring $REPO"

echo "- General settings: squash merge only, delete merged branches, issues on, wiki/projects off"
gh repo edit "$REPO" \
  --enable-issues \
  --enable-wiki=false \
  --enable-projects=false \
  --enable-discussions=false \
  --enable-squash-merge \
  --enable-merge-commit=false \
  --enable-rebase-merge=false \
  --delete-branch-on-merge \
  --description "A 21-agent Claude Code software delivery team: product, UX, architecture, backend, database, UI and QA agents with skills, commands and a sprint workflow."

echo "- Topics"
for t in claude-code ai-agents subagents multi-agent agile scrum sdlc; do
  gh repo edit "$REPO" --add-topic "$t" >/dev/null
done

echo "- Labels"
label() { gh label create "$1" --repo "$REPO" --color "$2" --description "$3" --force >/dev/null; }
label epic       "5319e7" "Large piece of work split into stories"
label story      "1d76db" "User story with acceptance criteria"
label bug        "d73a4a" "Something is not working"
label backend    "0e8a16" "Backend pod (Shivang, Surabhi, James)"
label database   "006b75" "Database pod (Luke, Linga)"
label ui         "fbca04" "UI pod (Leela, Mingyang, Deepika, Mingyue)"
label qa         "c5def5" "QA pod (Vaishali, Vijit, Rupali, Husna)"
label agent      "bfd4f2" "Change to an agent definition"
label blocked    "b60205" "Waiting on a dependency or decision"
label high-risk  "e99695" "Needs Ajay's dual review"

echo "- Ruleset on main: pull request required, no force push or deletion, linear history, validation must pass"
RULESET_JSON=$(cat <<'JSON'
{
  "name": "Protect main",
  "target": "branch",
  "enforcement": "active",
  "conditions": { "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] } },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    { "type": "required_linear_history" },
    { "type": "pull_request", "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": true } },
    { "type": "required_status_checks", "parameters": {
        "strict_required_status_checks_policy": false,
        "required_status_checks": [ { "context": "validate" } ] } }
  ]
}
JSON
)
EXISTING=$(gh api "repos/$REPO/rulesets" -q '.[] | select(.name=="Protect main") | .id' 2>/dev/null || true)
if [ -n "$EXISTING" ]; then
  echo "$RULESET_JSON" | gh api -X PUT "repos/$REPO/rulesets/$EXISTING" --input - >/dev/null && echo "  updated"
elif echo "$RULESET_JSON" | gh api -X POST "repos/$REPO/rulesets" --input - >/dev/null 2>/tmp/ruleset.err; then
  echo "  created"
else
  echo "  could not create the ruleset:"; sed 's/^/    /' /tmp/ruleset.err
  echo "  Rulesets on private repositories need GitHub Pro, Team or Enterprise. On GitHub Free, skip this step or make the repo public."
fi

echo "Done. See docs/configuration.md for the settings that need the web UI."
