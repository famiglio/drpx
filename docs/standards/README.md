# Standards

This project applies the standards of [rede](https://github.com/famiglio/rede) version 0.3.0, without changes. Each standard explains a convention to people, and links to the skill and the rule that agents follow.

When the project departs from a standard, the difference and the reason are in `<id>.local.md`, next to the standard.

## Workflow

- [New repositories](./bootstrap-repository.md): Start a new repository with everything a Famiglio starter has, one reviewed step at a time.
- [Development workflow](./plan-work-in-issues.md): Plan work as GitHub issues and pull requests, so anyone can resume it.
- [Git commits](./commit-change.md): Make commits that hold one logical change and are easy to review and revert.
- [Conventional commits](./writing-commit-messages.md): Write commit messages in one format that people and tools can read.
- [Pull requests and reviews](./review-pull-request.md): Open small pull requests, and review them with clear, labeled comments.
- [Quality checks](./run-quality-checks.md): Run the same checks on your machine that CI runs.
- [Branch rulesets](./configure-branch-ruleset.md): Protect the main branch, so every change reaches it through a reviewed pull request.
- [Repository hygiene](./audit-repository.md): Keep a repository easy to clone, set up, and understand.
- [Architecture decision records](./write-adr.md): Record why you made an important technical choice.
- [Versions and changelogs](./version-release.md): Choose version numbers and write changelogs that tell people if an update is safe.
- [commitizen](./version-with-commitizen.md): Let the commit messages decide the next version, and update every file that holds it.
- [Changesets](./version-with-changesets.md): Write release notes in each pull request, and let Changesets update the versions.
- [Releasing to PyPI](./publish-to-pypi.md): Check a Python package before you publish it, and publish it from CI without tokens.
- [Releasing to npm](./publish-to-npm.md): Check an npm package before you publish it, and publish it safely.
- [Dependency updates](./update-dependencies.md): Update dependencies in small, regular steps.

## Agents and documentation

- [Agent skills](./create-agent-skill.md): Write skills that agents choose at the right moment and follow without guessing.
- [Agent rules](./create-agent-rule.md): Write rules that agents follow in every matching session.
- [Standards](./create-standard.md): Write a standard that explains a convention to people.
- [Project docs](./write-docs.md): Document a project in docs/, and record how it applies the standards.
- [Installing the standards](./set-up-standards.md): Install the Famiglio standards that a project follows in its docs.
- [Setting up GitHub Copilot](./set-up-github-copilot.md): Install the Famiglio rules that GitHub Copilot follows in a project.
- [Agent plugins](./audit-agent-plugin.md): Check that a plugin gives every agent the same skills and rules, under one name and version.
- [AGENTS.md](./create-agents-md.md): Give every coding agent one short entry point to the project.

## Code

- [Accessibility](./build-accessible-interface.md): Build interfaces that work with a keyboard, a screen reader, or high zoom.
- [API errors](./handle-api-error.md): Return every API error in the same format.
- [Errors in TypeScript](./handle-typescript-error.md): Handle errors without losing their original cause.
- [Application configuration](./configure-twelve-factor-app.md): Keep settings that change between environments outside the code.
- [Logging](./write-structured-logs.md): Write logs as JSON, so you can search and filter them.
- [TypeScript modules](./writing-typescript-modules.md): Write imports and types that work with modern Node.js.
- [Code comments with JSDoc](./write-jsdoc.md): Document the code you export, so people can read it in their editor.
- [File headers](./writing-file-headers.md): Start each source file with a short comment that says why it exists.
- [Publishing to JSR](./publish-to-jsr.md): Write exports that JSR can publish without slow type checks.
- [File names](./naming-files.md): Name files in lowercase, with hyphens between words.
- [Script names](./naming-scripts.md): Name scripts in one pattern, so people can guess them.

## Security

- [Input validation](./validate-input.md): Check data when it enters your system, so the rest of the code can trust it.
- [Secrets](./manage-secrets.md): Keep passwords, keys, and tokens out of Git, logs, and the browser.
- [Supply chain security](./secure-dependencies.md): Reduce the risk that comes from the packages you install.
- [GitHub Actions security](./secure-github-actions.md): Give workflows only the access they need.

## Tools

- [CodeRabbit](./review-with-coderabbit.md): Get an AI review of your branch before a person reviews it.
- [CodeRabbit configuration](./configure-coderabbit.md): Let CodeRabbit review ready pull requests against the rules of your project.
- [Commitlint](./configure-commitlint.md): "Reject commit messages that do not follow the project's format."
- [CSpell](./configure-cspell.md): Find spelling mistakes in code and documentation.
- [czg](./configure-czg.md): Answer a few questions and get a commit message in the right format.
- [Docker](./create-dockerfile.md): Build container images that are small, repeatable, and do not run as root.
- [The .config folder](./use-dot-config.md): Put tool configuration in one folder, so the root of the repository stays short.
- [dotenvx](./encrypt-env-file.md): Encrypt `.env` files, so you can commit them and share them with your team.
- [EditorConfig](./configure-editorconfig.md): Give everyone the same indentation and line endings in any editor.
- [ESLint](./configure-eslint.md): Find likely bugs and inconsistent code.
- [Git settings](./configure-git.md): Set up Git once on each computer, so it works the same way everywhere.
- [Git attributes](./create-gitattributes.md): Store every text file with the same line endings, whatever system people use.
- [GitHub Actions](./create-github-workflow.md): Check every pull request automatically.
- [Workflow names](./naming-github-workflows.md): Name a GitHub Actions workflow after what it does.
- [Ignored files](./create-gitignore.md): Keep dependencies, build output, secrets, and logs out of the repository.
- [Monorepo structure](./bootstrap-monorepo-with-pnpm.md): Give every package of a monorepo the same shape, and keep the root for shared tools.
- [New Node.js projects](./bootstrap-node-project.md): Start every Node.js project with the same tools and checks.
- [New Python projects](./bootstrap-python-project.md): Start every Python project with the same tools and checks.
- [Lefthook](./configure-lefthook.md): Run checks automatically when you commit.
- [Playwright](./test-with-playwright.md): Test your application in a real browser, the way a person uses it.
- [pnpm](./managing-dependencies-with-pnpm.md): Install JavaScript packages, and manage projects that contain several packages.
- [Python with pnpm](./managing-python-dependencies-with-pnpm.md): Install the Python tools of a Node.js repository with the same pnpm install.
- [Prettier](./configure-prettier.md): Format your files automatically.
- [Renovate](./configure-renovate.md): Get a pull request when one of your dependencies has an update.
- [Ruff](./configure-ruff.md): Find likely bugs in Python code, and format it the same way everywhere.
- [Turborepo](./configure-turborepo.md): Run scripts across a monorepo in the right order, and skip work that is already done.
- [TypeScript](./configure-typescript.md): Use strict settings, and separate checking, building, and testing.
- [pytest](./test-with-pytest.md): Run fast, isolated tests for your Python code.
- [uv](./configure-uv.md): Install the same Python and the same packages on every computer and in CI.
- [Vitest](./test-with-vitest.md): Run fast tests for your TypeScript code.
- [VS Code](./configure-vscode.md): Share the same editor settings with everyone on the project.
