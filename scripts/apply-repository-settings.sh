#!/usr/bin/env bash
# Apply the GitHub settings that a template does not copy: merge options,
# labels, the release environments, and the ruleset that protects the default branch.
# Needs the GitHub CLI, signed in with admin access to the repository.
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
ruleset_file="${root}/.github/rulesets/protect-default-branch.json"

repo="$(gh repo view --json nameWithOwner --jq .nameWithOwner)"
permission="$(gh repo view --json viewerPermission --jq .viewerPermission)"
if [[ "${permission}" != "ADMIN" ]]; then
  printf 'You need admin access to %s, not %s.\n' "${repo}" "${permission}" >&2
  exit 1
fi

printf 'Applying the merge options to %s\n' "${repo}"
gh api --method PATCH "repos/${repo}" --silent \
  -F allow_squash_merge=true \
  -F allow_merge_commit=false \
  -F allow_rebase_merge=false \
  -F allow_auto_merge=true \
  -F delete_branch_on_merge=true \
  -f squash_merge_commit_title=PR_TITLE \
  -f squash_merge_commit_message=PR_BODY

printf 'Creating the labels\n'
gh label create dependencies --force \
  --color 0366d6 --description 'Updates a dependency'
gh label create blocked --force \
  --color b60205 --description 'Waits for a decision or another change'

# The release environments: only v* tags deploy to them, and the person who
# runs this script approves each run. Tags are not protected by the ruleset,
# so the approval keeps anyone with write access from publishing with a tag.
reviewer_id="$(gh api user --jq .id)"
create_release_environment() {
  local name="$1"
  printf 'Creating the %s environment\n' "${name}"
  gh api --method PUT "repos/${repo}/environments/${name}" --silent --input - << EOF
{
  "prevent_self_review": false,
  "reviewers": [{ "type": "User", "id": ${reviewer_id} }],
  "deployment_branch_policy": {
    "protected_branches": false,
    "custom_branch_policies": true
  }
}
EOF
  local tag_policy_id
  tag_policy_id="$(gh api "repos/${repo}/environments/${name}/deployment-branch-policies" \
    --jq '.branch_policies[] | select(.type == "tag" and .name == "v*") | .id')"
  if [[ -z "${tag_policy_id}" ]]; then
    gh api --method POST "repos/${repo}/environments/${name}/deployment-branch-policies" --silent \
      -f name='v*' -f type=tag
  fi
}
# The npm trusted publisher of the package names the npm environment.
create_release_environment npm
create_release_environment github-packages

# GitHub answers 403 to the ruleset API on a private repository of a free
# plan. Warn, and keep the other settings, instead of stopping halfway.
if ! ruleset_id="$(gh api "repos/${repo}/rulesets" --jq 'map(select(.name == "Protect the default branch")) | .[0].id // empty' 2>&1)"; then
  if grep -q 'Upgrade to GitHub Pro' <<< "${ruleset_id}"; then
    printf 'Skipped the ruleset: the plan of %s does not allow rulesets on a private repository.\n' "${repo}" >&2
    printf 'Make the repository public, or upgrade the plan, then run this script again.\n' >&2
    printf 'Done, without the ruleset.\n'
    exit 0
  fi
  printf '%s\n' "${ruleset_id}" >&2
  exit 1
fi

if [[ -n "${ruleset_id}" ]]; then
  printf 'Updating the ruleset %s\n' "${ruleset_id}"
  gh api --method PUT "repos/${repo}/rulesets/${ruleset_id}" --input "${ruleset_file}" --silent
else
  printf 'Creating the ruleset\n'
  gh api --method POST "repos/${repo}/rulesets" --input "${ruleset_file}" --silent
fi

printf 'Done. The rules on the default branch:\n'
gh api "repos/${repo}/rules/branches/$(gh repo view --json defaultBranchRef --jq .defaultBranchRef.name)" --jq '.[].type'
