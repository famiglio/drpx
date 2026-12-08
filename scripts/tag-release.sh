#!/usr/bin/env bash
# Tag a merged release: on main, after the chore(release) pull request of
# scripts/prepare-release.sh, push the tag v<version>. The tag starts
# .github/workflows/publish-npm.yml, which stages the version on npm.
# Usage: pnpm release:tag [--dry-run]
# Needs the GitHub CLI, signed in with push access to the repository.
set -euo pipefail

dry_run=false
for arg in "$@"; do
  case "${arg}" in
    --dry-run) dry_run=true ;;
    *)
      printf 'Unknown option: %s\nUsage: pnpm release:tag [--dry-run]\n' "${arg}" >&2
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
version="$(node -p 'require("./package.json").version')"
tag="v${version}"

[[ "$(git branch --show-current)" == main ]] || fail 'switch to main first.'
[[ -z "$(git status --porcelain)" ]] || fail 'the working tree has uncommitted changes.'
git fetch --quiet --tags origin main
[[ "$(git rev-parse HEAD)" == "$(git rev-parse origin/main)" ]] \
  || fail 'main differs from origin/main: run git pull first.'

# A squash merge keeps the title of the pull request: "chore(release): 1.2.3 (#45)".
subject="$(git log -1 --format=%s)"
[[ "${subject}" == "chore(release): ${version}" || "${subject}" == "chore(release): ${version} ("* ]] \
  || fail "the last commit of main is not the release of ${version}: ${subject}"

if git rev-parse --quiet --verify "refs/tags/${tag}" > /dev/null \
  || [[ -n "$(git ls-remote --tags origin "refs/tags/${tag}")" ]]; then
  fail "the tag ${tag} already exists."
fi
if [[ -n "$(npm view "${package}@${version}" version 2> /dev/null)" ]]; then
  fail "${package}@${version} is already on npm."
fi

if [[ "${dry_run}" == true ]]; then
  printf 'Dry run: would tag %s as %s and push the tag.\n' "$(git rev-parse --short HEAD)" "${tag}"
  exit 0
fi

git tag --annotate "${tag}" --message "Release ${tag}"
git push --quiet origin "refs/tags/${tag}"

repo="$(gh repo view --json nameWithOwner --jq .nameWithOwner)"
printf 'Pushed %s. Next:\n' "${tag}"
printf '1. Approve the npm environment of the Publish npm run: https://github.com/%s/actions/workflows/publish-npm.yml\n' "${repo}"
printf '2. Approve the staged version: npm stage list %s, then npm stage approve <stage-id>\n' "${package}"
