# drpx

Unified release CLI and multi-registry publishing orchestrator for Node.js and TypeScript monorepos. Supports Changesets, semantic-release, bumpp, and custom engines with npm, JSR, and GitHub Packages publishing.

## What's inside

- [`src/`](src/) and [`tests/`](tests/): the source of the package and its Vitest tests.
- [`package.json`](package.json), [`tsconfig.json`](tsconfig.json), and [`tsconfig.build.json`](tsconfig.build.json): the package, its scripts, and strict TypeScript from `@famiglio/typescript-config`.
- [`eslint.config.mjs`](eslint.config.mjs), [`prettier.config.mjs`](prettier.config.mjs), [`commitlint.config.mjs`](commitlint.config.mjs), [`cz.config.mjs`](cz.config.mjs), and [`.config/`](.config/): the famiglio configurations of ESLint, Prettier, Commitlint, czg, CSpell, and Lefthook.
- [`.changeset/`](.changeset/): the Changesets configuration and the changes waiting for the next release.
- [`docs/adr/`](docs/adr/): the architecture decisions.
- [`AGENTS.md`](AGENTS.md): the entry point for every coding agent.
- [`docs/rules/`](docs/rules/README.md): the rede rules that agents follow.
- [`docs/standards/`](docs/standards/README.md): the standards that explain the rules to people.
- `.agents/skills/`: the rede skills, linked from `.claude/skills/` and `.openhands/skills/`, and pinned in `skills-lock.json`.
- [`CLAUDE.md`](CLAUDE.md): imports `AGENTS.md` for Claude Code.
- [`.github/`](.github/): the GitHub Copilot instructions, and the issue and pull request templates.
- [`.github/workflows/`](.github/workflows/): the checks of every pull request - the Conventional Commits title, the code quality, the tests, and the build, and the workflows themselves, with actionlint and zizmor - and the workflow that cleans up a new repository created from the template.
- [`.github/rulesets/`](.github/rulesets/) and [`scripts/apply-repository-settings.sh`](scripts/apply-repository-settings.sh): the ruleset that protects `main` and the other settings that GitHub does not copy from a template.
- [`.github/renovate.json5`](.github/renovate.json5): weekly, grouped dependency updates with Renovate.
- [`.coderabbit.yaml`](.coderabbit.yaml): CodeRabbit reviews of ready pull requests, against the rules in `docs/rules/`.

## Prerequisites

- [Git](https://git-scm.com/)
- [Node.js](https://nodejs.org/) 26, the version in [`.nvmrc`](.nvmrc)
- [pnpm](https://pnpm.io/) 12, the version in `packageManager` of [`package.json`](package.json)
- [GitHub CLI](https://cli.github.com/), signed in with `gh auth login`

## Setup

```sh
git clone https://github.com/famiglio/drpx.git
cd drpx
pnpm install
```

`pnpm install` also installs the Git hooks, which fix and check the staged files and check each commit message.

## Checks

```sh
pnpm lint:fix   # fix ESLint problems and format the files
pnpm lint:check # ESLint, Prettier, CSpell, and tsc, read-only
pnpm test       # the Vitest tests
pnpm build      # compile src/ to dist/
```

The full list is in [`AGENTS.md`](AGENTS.md#commands).

The CI jobs that every pull request must pass are required by the ruleset of `main`. When you add a job, add its `name` to `required_status_checks` in [`.github/rulesets/protect-default-branch.json`](.github/rulesets/protect-default-branch.json), and run `scripts/apply-repository-settings.sh` again. Add only jobs that run on every pull request: a required check that never starts blocks the merge.

## Contributing

Read the [contributing guide](CONTRIBUTING.md) and the [code of conduct](CODE_OF_CONDUCT.md). Report vulnerabilities as the [security policy](SECURITY.md) says.

## License

[MIT](LICENSE)
