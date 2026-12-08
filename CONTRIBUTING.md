# Contributing to drpx

Thanks for helping. This guide applies to this repository and takes precedence over the [Famiglio organization guide](https://github.com/famiglio/.github/blob/main/CONTRIBUTING.md).

By taking part, you agree to follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to help

- **Report a bug.** Open an issue with the steps to reproduce it, what you expected, and what happened instead.
- **Suggest a change.** Open an issue that explains the problem before you write code. This avoids work on changes we can't accept.
- **Improve the docs.** Typos, unclear steps, and missing examples are all worth a pull request.
- **Send code.** Pick an open issue, or open one first for anything larger than a small fix.

Do not report security vulnerabilities in public issues. Follow the [security policy](SECURITY.md).

## Set up your environment

```sh
git clone https://github.com/famiglio/drpx.git
cd drpx
pnpm install
```

You need Node.js 26 and pnpm 12. Before you commit, run `pnpm lint:fix`, then `pnpm lint:check` and `pnpm test`. The other commands are in [`AGENTS.md`](AGENTS.md#commands).

If your change matters to the people who use the package, add a changeset: a file in `.changeset/` with the release level and a note for them.

## Follow the rules

This repository follows the [rede](https://github.com/famiglio/rede) rules in [`docs/rules/`](docs/rules/). The [standards](docs/standards/README.md) explain them to people. Read a rule before you change the files it covers.

## Plan the work in issues

1. Split each request into atomic changes, and open one issue for each.
2. Create one branch for the plan from an up-to-date `main`, named `<type>/<slug>`, for example `docs/contributing-guide`. Never commit to `main`.
3. Work on one issue at a time, from the lowest number. Commit, push, and close the issue with a comment that names the commit.
4. Finish every open issue before you start a new plan.

See [`docs/rules/issue-workflow.md`](docs/rules/issue-workflow.md) for the details.

## Commit messages

We use [Conventional Commits](https://www.conventionalcommits.org/):

```text
<type>(<scope>): <short summary>
```

Write the summary in the imperative, starting with a lowercase letter, without a final period. Common types are `feat`, `fix`, `docs`, `refactor`, `perf`, `test`, and `chore`. Mark breaking changes with `!` and a `BREAKING CHANGE:` footer.

Keep each commit atomic, stage explicit paths, and never commit secrets. See [`docs/rules/commit-messages.md`](docs/rules/commit-messages.md) and [`docs/rules/atomic-commits.md`](docs/rules/atomic-commits.md).

## Open a pull request

- Open one draft pull request for the plan, with a Conventional Commits title and `Closes #N` for each issue.
- Keep it small enough to review, about 400 changed lines without lock files.
- Say why the change is needed, what changed, and which checks ran. Name the checks that did not run.
- Read the whole diff before you mark it ready.
- A maintainer squash-merges it once it's approved.

Reviews use [Conventional Comments](https://conventionalcomments.org/) labels, such as `issue (blocking):` and `suggestion (non-blocking):`. See [`docs/rules/pull-requests.md`](docs/rules/pull-requests.md).

## License

By contributing, you agree that your contributions are licensed under the license of this repository.
