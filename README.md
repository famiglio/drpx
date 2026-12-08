# starter

The starting point for new [Famiglio](https://github.com/famiglio) repositories. It comes with the [rede](https://github.com/famiglio/rede) plugin, which contains the skills, rules, and standards for coding agents and people, and with the baseline files every repository needs.

## What's inside

- [`AGENTS.md`](AGENTS.md): the entry point for every coding agent.
- [`docs/rules/`](docs/rules/README.md): the rede rules that agents follow.
- [`docs/standards/`](docs/standards/README.md): the standards that explain the rules to people.
- `.agents/skills/`: the rede skills, linked from `.claude/skills/` and `.openhands/skills/`, and pinned in `skills-lock.json`.
- [`CLAUDE.md`](CLAUDE.md): imports `AGENTS.md` for Claude Code.
- [`.github/`](.github/): the GitHub Copilot instructions, and the issue and pull request templates.
- [`.github/workflows/`](.github/workflows/): the checks of every pull request - the Conventional Commits title and the workflows themselves, with actionlint and zizmor - and the workflow that cleans up a new repository created from the template.
- [`.github/rulesets/`](.github/rulesets/) and [`scripts/apply-repository-settings.sh`](scripts/apply-repository-settings.sh): the ruleset that protects `main` and the other settings that GitHub does not copy from a template.
- [`.github/renovate.json5`](.github/renovate.json5): weekly, grouped dependency updates with Renovate.
- [`.coderabbit.yaml`](.coderabbit.yaml): CodeRabbit reviews of ready pull requests, against the rules in `docs/rules/`.

<!-- template:start -->

## Use this template

1. On GitHub, select **Use this template** > **Create a new repository**.
2. Wait for the **Clean Up Template** workflow. On the first push, it replaces the `starter` name and links with the new repository's, takes the description from GitHub, removes this section, and removes the guide that rebuilds `famiglio/starter`. Then delete `.github/workflows/clean-up-template.yml`: GitHub does not let a workflow change workflow files.
3. Apply the settings that GitHub does not copy from a template - merge options, labels, and the ruleset that protects `main`:

   ```sh
   scripts/apply-repository-settings.sh
   ```

   On a private repository, GitHub allows rulesets only on paid plans. On a free plan, the script applies the other settings and skips the ruleset with a warning: make the repository public, or upgrade the plan, and run it again.

4. Check the copyright holder in [`LICENSE`](LICENSE) and the contact in [`SECURITY.md`](SECURITY.md).
5. Set up the project with the `bootstrap-repository` skill: for example, ask your agent to run `/rede:bootstrap-repository` for an npm package, a pnpm monorepo, or a Python project. It adds the tools, the commands, and the CI checks, and lists them here and in [`AGENTS.md`](AGENTS.md#commands).
6. Remove the rules that do not apply from [`docs/rules/`](docs/rules/README.md), [`AGENTS.md`](AGENTS.md), and `.github/`, such as `jsr`, `jsdoc`, and `typescript-*` in a Python project.

<!-- template:end -->

## Prerequisites

- [Git](https://git-scm.com/)
- [GitHub CLI](https://cli.github.com/), signed in with `gh auth login`

## Setup

```sh
git clone https://github.com/famiglio/starter.git
cd starter
```

## Checks

The project has no tooling yet. When it has, the install, fix, check, and test commands are listed here and in [`AGENTS.md`](AGENTS.md#commands).

The CI jobs that every pull request must pass are required by the ruleset of `main`. When you add a job, add its `name` to `required_status_checks` in [`.github/rulesets/protect-default-branch.json`](.github/rulesets/protect-default-branch.json), and run `scripts/apply-repository-settings.sh` again. Add only jobs that run on every pull request: a required check that never starts blocks the merge.

## Contributing

Read the [contributing guide](CONTRIBUTING.md) and the [code of conduct](CODE_OF_CONDUCT.md). Report vulnerabilities as the [security policy](SECURITY.md) says.

## License

[MIT](LICENSE)
