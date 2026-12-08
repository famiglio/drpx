#!/usr/bin/env bash
# Prepare a release: turn the pending changesets into a version bump and a
# changelog on chore/release-<version>, check it, and open its pull request.
# After the merge, run scripts/tag-release.sh.
# Usage: pnpm release:prepare [--dry-run]
# Needs the GitHub CLI, signed in with push access to the repository.
set -euo pipefail

dry_run=false
for arg in "$@"; do
  case "${arg}" in
    --dry-run) dry_run=true ;;
    *)
      printf 'Unknown option: %s\nUsage: pnpm release:prepare [--dry-run]\n' "${arg}" >&2
      exit 2
      ;;
  esac
done

fail() {
  printf 'Error: %s\n' "$1" >&2
  exit 1
}

cd "$(git rev-parse --show-toplevel)" || exit 1
package="$(node -p 'require("./package.json").name')"

[[ "$(git branch --show-current)" == main ]] || fail 'switch to main first.'
[[ -z "$(git status --porcelain)" ]] || fail 'the working tree has uncommitted changes.'
git fetch --quiet origin main
[[ "$(git rev-parse HEAD)" == "$(git rev-parse origin/main)" ]] \
  || fail 'main differs from origin/main: run git pull first.'

# The plan of the pending changesets, as JSON.
status_file="$(mktemp)"
remove_status_file() {
  rm -f "${status_file}"
}
trap remove_status_file EXIT
if ! pnpm exec changeset status --output "${status_file}" > /dev/null 2>&1; then
  fail 'no changeset is waiting in .changeset/: there is nothing to release.'
fi
version="$(node -e '
const status = JSON.parse(require("node:fs").readFileSync(process.argv[1], "utf8"));
const release = status.releases.find((r) => r.name === process.argv[2] && r.type !== "none");
process.stdout.write(release ? release.newVersion : "");
' "${status_file}" "${package}")"
[[ -n "${version}" ]] || fail "no changeset releases ${package}."

branch="chore/release-${version}"
title="chore(release): ${version}"

if git rev-parse --quiet --verify "refs/tags/v${version}" > /dev/null \
  || [[ -n "$(git ls-remote --tags origin "refs/tags/v${version}")" ]]; then
  fail "the tag v${version} already exists."
fi
if [[ -n "$(npm view "${package}@${version}" version 2> /dev/null)" ]]; then
  fail "${package}@${version} is already on npm."
fi
if git rev-parse --quiet --verify "refs/heads/${branch}" > /dev/null \
  || [[ -n "$(git ls-remote --heads origin "${branch}")" ]]; then
  fail "the branch ${branch} already exists: finish or delete its release first."
fi

printf 'Release %s %s, from these changesets:\n' "${package}" "${version}"
node -e '
const status = JSON.parse(require("node:fs").readFileSync(process.argv[1], "utf8"));
for (const c of status.changesets) console.log("- " + c.id + ": " + c.summary.split("\n")[0]);
' "${status_file}"

if [[ "${dry_run}" == true ]]; then
  printf '\nDry run: would create %s, run changeset version and the checks,\n' "${branch}"
  printf 'commit "%s", push it, and open its pull request.\n' "${title}"
  exit 0
fi

git switch --quiet --create "${branch}"
# @changesets/changelog-github reads the pull requests with this token.
GITHUB_TOKEN="${GITHUB_TOKEN:-$(gh auth token)}" pnpm exec changeset version

[[ "$(node -p 'require("./package.json").version')" == "${version}" ]] \
  || fail "changeset version did not set the version to ${version}."

pnpm run lint:check
pnpm run test
pnpm run build

git add package.json CHANGELOG.md .changeset
git commit --quiet --message "${title}"
git push --quiet --set-upstream origin "${branch}"

# The changelog section of this version is the body of the pull request.
body="$(awk -v heading="## ${version}" '
  $0 == heading { found = 1; next }
  found && /^## / { exit }
  found { print }
' CHANGELOG.md)"
gh pr create --base main --head "${branch}" --title "${title}" --body "Releases ${package} ${version}.

${body}

After the merge, run \`pnpm release:tag\` on main."

printf '\nNext: merge the pull request, then run pnpm release:tag on main.\n'
