# AGENTS.md

Read this file at the start of every session. It is the entry point for every coding agent in this repository.

## Start of a session

1. Read the Git state: `git status` and `git log --oneline -10`.
2. Read the open issues and pull requests: `gh issue list` and `gh pr list`.
3. Finish the open work before you start something new.

## Commands

Use Node.js 26 (`.nvmrc`) and pnpm 12 (`packageManager`).

| Command                | What it does                                                     |
| ---------------------- | ---------------------------------------------------------------- |
| `pnpm install`         | Installs the dependencies and the Git hooks                      |
| `pnpm lint:fix`        | Fixes ESLint problems, then formats the files                    |
| `pnpm lint:check`      | Runs ESLint, Prettier, CSpell, and `tsc`, read-only              |
| `pnpm test`            | Runs the Vitest tests once                                       |
| `pnpm test:coverage`   | Runs the tests with a coverage report                            |
| `pnpm build`           | Compiles `src/` to `dist/`                                       |
| `pnpm commit`          | Writes a Conventional Commits message with czg                   |
| `pnpm release:prepare` | Opens the release pull request from the changesets (maintainers) |
| `pnpm release:tag`     | Tags the merged release, which stages it on npm (maintainers)    |

Run `pnpm lint:fix`, then `pnpm lint:check` and `pnpm test`, before every commit.

Add a changeset in `.changeset/` when a change matters to the people who use the package. Never run the release scripts unless a maintainer asks: the README explains the release.

When you add a CI job that runs on every pull request, add its `name` to `required_status_checks` in `.github/rulesets/protect-default-branch.json`, and ask a person with admin access to run `scripts/apply-repository-settings.sh`.

## Rules

Read the whole rule before you apply it. The rules come from [rede](https://github.com/famiglio/rede) 0.3.0, and the standards in [`docs/standards/`](docs/standards/README.md) explain them to people.

- [`docs/rules/accessibility.md`](docs/rules/accessibility.md): Build interfaces that meet WCAG 2.2 AA - native elements, keyboard access, visible focus, accessible names, contrast, reduced motion, and target sizes.
- [`docs/rules/api-errors.md`](docs/rules/api-errors.md): Return every HTTP API error as RFC 9457 Problem Details with an accurate status code, and never expose internal details.
- [`docs/rules/architecture-decisions.md`](docs/rules/architecture-decisions.md): Record hard-to-reverse architecture decisions as numbered MADR files in docs/adr/, and never rewrite an accepted one.
- [`docs/rules/atomic-commits.md`](docs/rules/atomic-commits.md): Keep Git commits atomic, stage explicit paths, exclude secrets, protect shared history, and preserve hooks.
- [`docs/rules/commit-messages.md`](docs/rules/commit-messages.md): Write commit messages in the Conventional Commits format, following the repository's Commitlint and czg configuration.
- [`docs/rules/file-names.md`](docs/rules/file-names.md): Name new files and folders in lowercase kebab-case with lowercase extensions, keep the standard uppercase names, and rename case-only changes in two steps.
- [`docs/rules/github-actions-security.md`](docs/rules/github-actions-security.md): Harden GitHub Actions workflows - least-privilege permissions, actions pinned to commit SHAs, no persisted credentials, no untrusted input in scripts, and no pull request code under pull_request_target.
- [`docs/rules/input-validation.md`](docs/rules/input-validation.md): Validate untrusted data where it enters the system with strict schemas, limit its size, and block path traversal, injection, and forged webhooks.
- [`docs/rules/issue-workflow.md`](docs/rules/issue-workflow.md): Plan each request as atomic GitHub issues, and close all of them before planning the next request, so any agent or person can resume interrupted work.
- [`docs/rules/jsdoc.md`](docs/rules/jsdoc.md): Document TypeScript modules and public exports with short JSDoc that does not repeat the types.
- [`docs/rules/jsr.md`](docs/rules/jsr.md): Keep TypeScript packages publishable on JSR - explicit types on public exports, no global augmentation, pure ESM, and portable file names.
- [`docs/rules/logging.md`](docs/rules/logging.md): Write service logs as one-line JSON with a time, a level, a static message, the service, and a trace ID, and redact secrets and personal data.
- [`docs/rules/pull-requests.md`](docs/rules/pull-requests.md): Keep pull requests focused and self-reviewed, report checks truthfully, and review with Conventional Comments that say what blocks the merge.
- [`docs/rules/quality-checks.md`](docs/rules/quality-checks.md): Run the project's fixers after editing, and pass its read-only checks before committing or marking a pull request ready.
- [`docs/rules/repository-baseline.md`](docs/rules/repository-baseline.md): Keep the repository easy to clone, set up, and understand - baseline files, pinned runtimes, a tidy root, and no committed build output.
- [`docs/rules/runtime-configuration.md`](docs/rules/runtime-configuration.md): Keep settings that change between environments outside the code, read and validate them in one module at startup, and never give secrets a default.
- [`docs/rules/script-names.md`](docs/rules/script-names.md): Name package.json scripts action:target:modifier, ending in check or fix, keep them sorted, and name files under scripts/ in kebab-case.
- [`docs/rules/secrets.md`](docs/rules/secrets.md): Keep secrets out of Git, logs, and browser bundles, keep .env.example up to date, and rotate any secret that leaked.
- [`docs/rules/supply-chain.md`](docs/rules/supply-chain.md): Protect dependencies and releases - committed lock files, frozen installs, approved build scripts, a release delay, audits, few dependencies, and provenance.
- [`docs/rules/typescript-errors.md`](docs/rules/typescript-errors.md): Handle TypeScript errors explicitly - throw Error objects, narrow unknown catch values, keep the cause, and never swallow errors.
- [`docs/rules/typescript-modules.md`](docs/rules/typescript-modules.md): Write TypeScript as ES modules that match the project's compiler options - .js extensions in relative imports, node: built-ins, import type, and explicit types on exports.
- [`docs/rules/versioning.md`](docs/rules/versioning.md): Choose SemVer release levels, tag releases safely, and write changelogs for the people who use the package.
- [`docs/rules/workflow-names.md`](docs/rules/workflow-names.md): Name each GitHub Actions workflow file after what it does, in kebab-case, starting with a verb.
