# GitHub Copilot Instructions

Follow [`AGENTS.md`](../AGENTS.md) for the start of each session, the commands, and the checks. The rules in [`docs/rules/`](../docs/rules/) are the source: read the whole rule before you apply it.

The rules in `docs/rules/` come from [rede](https://github.com/famiglio/rede) 0.3.0.

## Always apply

- [`atomic-commits`](../docs/rules/atomic-commits.md): Keep Git commits atomic, stage explicit paths, exclude secrets, protect shared history, and preserve hooks.
- [`commit-messages`](../docs/rules/commit-messages.md): Write commit messages in the Conventional Commits format, following the repository's Commitlint and czg configuration.
- [`file-names`](../docs/rules/file-names.md): Name new files and folders in lowercase kebab-case with lowercase extensions, keep the standard uppercase names, and rename case-only changes in two steps.
- [`issue-workflow`](../docs/rules/issue-workflow.md): Plan each request as atomic GitHub issues, and close all of them before planning the next request, so any agent or person can resume interrupted work.
- [`pull-requests`](../docs/rules/pull-requests.md): Keep pull requests focused and self-reviewed, report checks truthfully, and review with Conventional Comments that say what blocks the merge.
- [`quality-checks`](../docs/rules/quality-checks.md): Run the project's fixers after editing, and pass its read-only checks before committing or marking a pull request ready.
- [`repository-baseline`](../docs/rules/repository-baseline.md): Keep the repository easy to clone, set up, and understand - baseline files, pinned runtimes, a tidy root, and no committed build output.
- [`secrets`](../docs/rules/secrets.md): Keep secrets out of Git, logs, and browser bundles, keep .env.example up to date, and rotate any secret that leaked.

## Apply when relevant

- [`api-errors`](../docs/rules/api-errors.md): Return every HTTP API error as RFC 9457 Problem Details with an accurate status code, and never expose internal details.
- [`architecture-decisions`](../docs/rules/architecture-decisions.md): Record hard-to-reverse architecture decisions as numbered MADR files in docs/adr/, and never rewrite an accepted one.
- [`input-validation`](../docs/rules/input-validation.md): Validate untrusted data where it enters the system with strict schemas, limit its size, and block path traversal, injection, and forged webhooks.
- [`logging`](../docs/rules/logging.md): Write service logs as one-line JSON with a time, a level, a static message, the service, and a trace ID, and redact secrets and personal data.
- [`runtime-configuration`](../docs/rules/runtime-configuration.md): Keep settings that change between environments outside the code, read and validate them in one module at startup, and never give secrets a default.

## Apply to matching files

The files in [`instructions/`](./instructions/) apply the rules that have globs to the matching files only.
