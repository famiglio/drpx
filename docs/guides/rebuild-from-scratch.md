# Rebuild the Starter From Scratch

This guide rebuilds `famiglio/starter` in a new, empty repository with the prompts that built it, without cloning it. Most prompts run a skill of the [rede](https://github.com/famiglio/rede) plugin, written as `/rede:<skill>` in Claude Code. The others are plain requests that you paste into the agent. Run them in the order of this page: each section builds on the one before it, and the result matches the template file for file.

The agent follows the rules that rede installs, so after the first section it plans each request as GitHub issues, works on a branch, and opens a pull request. It never merges: you squash-merge each pull request before you start the next section. Replace the values in angle brackets, such as `<owner>/<name>`, with your own.

## Before you start

You need Git, the [GitHub CLI](https://cli.github.com/) signed in with `gh auth login`, Node.js for `npx`, and Claude Code. The account must administer the repository, because the last sections change its settings. Create the empty repository and open Claude Code in it:

```sh
gh repo create <owner>/<name> --public --clone
cd <name>
claude
```

## Install rede

Add the `famiglio` marketplace and install the plugin, so the `/rede:*` skills and prompts are available:

```text
/plugin marketplace add famiglio/rede
/plugin install rede@famiglio
```

The template also keeps the skills inside the repository, so that agents without the plugin, and people, can read them. Install them with the skills CLI, from both rede and spellbook. Choose every skill, and choose Claude Code and OpenHands as agents: the CLI writes the skills to `.agents/skills/`, links them from `.claude/skills/` and `.openhands/skills/`, and pins them in `skills-lock.json`.

```sh
npx skills add famiglio/rede
npx skills add famiglio/spellbook
```

Then ask the agent to turn the plugin on for everyone who opens the project:

```text
Create .claude/settings.json that enables the rede@famiglio plugin for this project, so every Claude Code session here loads it.
```

## Add the rules, the standards, and the agent entry points

Install every rede rule. The skill copies them to `rules/`, lists the rules that always apply in `.github/copilot-instructions.md`, and adds one `.github/instructions/` file for each rule that applies to some files only. Answer "all" when it asks which rules to install.

```text
/rede:set-up-github-copilot
```

The template keeps the rules next to the standards, in `docs/rules/`. Move them and fix every link:

```text
Move rules/ to docs/rules/ with git mv, and update every link to it in AGENTS.md, CONTRIBUTING.md, README.md, .github/copilot-instructions.md, and .github/instructions/. Leave the files copied from rede unchanged.
```

Install every standard, again answering "all". The skill copies them to `docs/standards/`, points their links to the rede release, writes their labels to `.config/standards/labels.txt`, and lists them in `docs/standards/README.md`.

```text
/rede:set-up-standards
```

Write the entry point that every agent reads first, and the file that makes Claude Code read it:

```text
/rede:create-agents-md Link every rule in docs/rules/, say that the project has no tooling yet, and add CLAUDE.md with the single line @AGENTS.md.
```

Describe the generated folders, so nobody edits them by hand:

```text
Write docs/README.md as the index of docs/: a sentence that says it is the documentation of this repository, for the people and the coding agents who work on it, then a "Rules and standards" section that holds a GitHub WARNING alert that ./standards and ./rules are generated from rede and must not be edited by hand, and one line for each folder. Then write docs/rules/README.md with the same kind of warning, saying that the @famiglio/rede skills generate the rules, a section on how agents, GitHub Copilot, and people use them, and one line per rule with its link and its description.
```

Commit this first state straight to `main`, which has nothing to protect yet:

```text
/rede:commit-change Commit everything as "chore: add rede rules, skills, and standards" on main, then push.
```

## Add the community files

These files tell people how to contribute, how to report a vulnerability, and how to behave. Every request from here on goes through issues and a pull request.

```text
/rede:plan-request Add CONTRIBUTING.md (how to set up, plan the work in issues, write commits, and open pull requests, following the rules in docs/rules/ and taking precedence over the famiglio organization guide), SECURITY.md (private vulnerability reporting first, then email to <security contact email>, with response times), and CODE_OF_CONDUCT.md (Contributor Covenant 2.1, with <conduct contact email>).
```

```text
/rede:ship-change
```

## Add the baseline files

A new person must be able to clone the repository and understand it from the README alone. Plan the work, then let each skill write its file:

```text
/rede:plan-request Add the repository baseline files: .gitignore, .gitattributes, .editorconfig, an MIT LICENSE for <copyright holder>, and a README with the purpose, what's inside, the prerequisites, the setup, the checks, and the links to the contributing guide, the code of conduct, and the security policy.
```

```text
/rede:create-gitignore Cover Node.js, Python caches and build output, Python environments, operating-system files, and editor files.
```

```text
/rede:create-gitattributes Store text with LF line endings, mark images, fonts, and PDFs as binary, and mark pnpm-lock.yaml and uv.lock as generated with -diff linguist-generated=true.
```

```text
/rede:configure-editorconfig
```

```text
/rede:write-docs Write the README of this template: rede is a plugin that contains the skills, rules, and standards for coding agents and people, and the README lists what's inside, the prerequisites, the setup, and the checks.
```

When the issues are closed, check the result and open the pull request:

```text
/rede:audit-repository
```

```text
/rede:ship-change
```

## Add the issue and pull request templates

```text
/rede:plan-request Add GitHub issue templates for bug reports and feature requests, with a config.yml that disables blank issues and links the security policy, and a pull request template with the sections Why, What changed (with Closes #), Type of change, Checks (never write that a check passed if it did not run), and a checklist that follows CONTRIBUTING.md, Conventional Commits, and about 400 changed lines.
```

```text
/rede:ship-change
```

## Connect CodeRabbit and Renovate

Both apps must already be installed on the repository or its organization by a person. CodeRabbit reviews ready pull requests against the rules, and Renovate proposes grouped dependency updates.

```text
/rede:configure-coderabbit Point filePatterns to docs/rules/*.md.
```

```text
/rede:configure-renovate Write .github/renovate.json5, and give every package rule a description.
```

```text
/rede:configure-vscode Recommend only the extensions that every project uses whatever its language: EditorConfig, JSON5, CSpell, and ShellCheck. Copy .vscode/settings.json from famiglio/spellbook, and comment out, with the extension each one needs, the settings of the extensions that the template does not recommend (Prettier, ESLint, Ruff, Python, rust-analyzer) and the CSpell import of .config/cspell.yaml, which the template does not have yet. Leave format on save off until a formatter is installed.
```

Document both apps for the people who work on the repository:

```text
/rede:write-docs Write docs/integrations/coderabbit.md and docs/integrations/renovate.md, and list them under an "Integrations" section of docs/README.md. For each app, explain what it does here and how its configuration file sets it up, then how to install its CLI, how to sign in, and how to check the configuration. For CodeRabbit, give the official install script and the npm package, coderabbit auth login, a local review with coderabbit review --base main, and coderabbit config validate. For Renovate, give the Dependency Dashboard, the Mend dashboard at developer.mend.io, the renovate npm package, a GitHub token from gh auth token passed to one command only, renovate-config-validator --strict without a file name, and a local dry run with --platform=local.
```

```text
/rede:ship-change
```

## Add the checks that every pull request runs

The template has no language yet, so its checks cover only what every project shares: the pull request title, which becomes the commit message of a squash merge, and the workflows themselves.

```text
/rede:plan-request Add two GitHub Actions workflows with every action pinned to a commit SHA: check-pr-title.yml, with a job named "PR title" that checks the title follows Conventional Commits with amannn/action-semantic-pull-request, and check-workflows.yml, with a job named "Workflows" that runs actionlint from its Docker image pinned by digest and zizmor with advanced-security turned off.
```

```text
/rede:create-github-workflow
```

```text
/rede:secure-github-actions
```

```text
/rede:ship-change
```

## Turn the repository into a template

GitHub copies only the files of a template: not its rulesets, labels, or merge settings. The template therefore keeps those settings in files, with a script that applies them, and a workflow that renames a new repository on its first push.

```text
/rede:plan-request Make this repository a template. Save the ruleset that protects the default branch in .github/rulesets/protect-default-branch.json, requiring the "PR title" and "Workflows" checks from GitHub Actions. Add scripts/apply-repository-settings.sh, which checks for admin access, allows only squash merges with the pull request title and body, turns on auto-merge and branch deletion after merge, creates the dependencies and blocked labels, and creates or updates the ruleset. Add .github/workflows/clean-up-template.yml, which runs on push to main only outside famiglio/starter, and only while the README has a template:start marker: it replaces the starter name and links with the new repository's, writes its description into the README, removes the template section, and pushes the commit, without deleting itself because GITHUB_TOKEN cannot change workflow files. Add a "Use this template" section to the README between template:start and template:end comments, and explain in the README and in AGENTS.md that a new CI job must be added to the saved ruleset before the settings script runs again. Finally, list in "What's inside" of the README every file that makes the template: CLAUDE.md, the issue and pull request templates, the workflows, the ruleset and the settings script, .github/renovate.json5, and .coderabbit.yaml.
```

```text
/rede:naming-scripts
```

```text
/rede:naming-github-workflows
```

```text
/rede:ship-change
```

Once that pull request is merged, mark the repository as a template, so GitHub shows "Use this template":

```sh
gh repo edit <owner>/<name> --template
```

## Protect main and apply the settings

The ruleset forbids deleting `main` and force pushes, accepts changes only through squash-merged pull requests, and requires the two checks. Review it before you apply it, because it changes how everyone works on the repository.

```text
/rede:configure-branch-ruleset Use the ruleset saved in .github/rulesets/protect-default-branch.json.
```

Then apply the rest of the settings with the script, from the root of the repository:

```sh
scripts/apply-repository-settings.sh
```

## Add this guide

The last file of the template is this guide. Copy it from `famiglio/starter`, so the next person can rebuild the repository too:

```text
/rede:plan-request Copy docs/guides/rebuild-from-scratch.md from famiglio/starter, with gh api 'repos/famiglio/starter/contents/docs/guides/rebuild-from-scratch.md' --jq .content | base64 -d, and list it under a "Guides" section of docs/README.md, introduced by "Step-by-step instructions for a whole task."
```

```text
/rede:ship-change
```

## Check the result

Audit the repository a last time, and compare its files with the template's. The only differences should be the name, the description, and the contacts that you chose.

```text
/rede:audit-repository Then compare git ls-files with the files of famiglio/starter, listed with gh api 'repos/famiglio/starter/git/trees/HEAD?recursive=1', and tell me every file that differs or is missing, and why.
```
